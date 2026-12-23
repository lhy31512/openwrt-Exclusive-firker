#!/bin/bash
#=============================================================
# https://github.com/P3TERX/Actions-OpenWrt
# File name: diy-part1.sh
# Description: OpenWrt DIY script part 1 (Before Update feeds)
# Lisence: MIT
# Author: P3TERX
# Blog: https://p3terx.com
#=============================================================

# Uncomment a feed source
#sed -i 's/^#\(.*helloworld\)/\1/' feeds.conf.default

# 【注意】coolsnowwolf lede master 原生没有6.12内核补丁，修改此处会编译失败！
# 如需6.12，需要自行导入完整内核补丁集
sed -i 's/KERNEL_PATCHVER:=6.6/KERNEL_PATCHVER:=6.12/g' ./target/linux/x86/Makefile

function merge_package(){
    repo=`echo $1 | rev | cut -d'/' -f 1 | rev`
    pkg=`echo $2 | rev | cut -d'/' -f 1 | rev`
    git clone --depth=1 --single-branch $1 || exit 1
    mv $2 package/custom/
    rm -rf $repo
}
function drop_package(){
    find package/ -follow -name $1 -not -path "package/custom/*" | xargs -rt rm -rf
}

rm -rf package/custom; mkdir -p package/custom

git clone https://github.com/firker/diy-ziyong -b 2305 package/diy-ziyong || exit 1
git clone https://github.com/jerrykuku/luci-theme-argon.git  package/luci-theme-argon || exit 1
git clone https://github.com/jerrykuku/luci-app-argon-config.git  package/luci-app-argon-config || exit 1
git clone -b js https://github.com/sirpdboy/luci-theme-kucat.git  package/luci-theme-kucat || exit 1
git clone https://github.com/timsaya/openwrt-bandix  package/openwrt-bandix || exit 1
git clone https://github.com/timsaya/luci-app-bandix  package/luci-app-bandix || exit 1
git clone https://github.com/sirpdboy/luci-app-netspeedtest  package/luci-app-netspeedtest || exit 1
git clone https://github.com/xiaorouji/openwrt-passwall.git package/passwall || exit 1
git clone https://github.com/sirpdboy/luci-app-advancedplus.git package/luci-app-advancedplus || exit 1
git clone https://github.com/sirpdboy/luci-app-taskplan package/luci-app-taskplan || exit 1
git clone https://github.com/sirpdboy/luci-app-eqosplus package/luci-app-eqosplus || exit 1
git clone https://github.com/tty228/luci-app-wechatpush.git package/luci-app-serverchan || exit 1
git clone https://github.com/sirpdboy/luci-app-lucky.git package/lucky || exit 1

# 修复路径错误
chmod 755 ./package/lucky/root/usr/bin/luckyarch

find ./ | grep Makefile | grep mosdns | xargs rm -f
git clone https://github.com/sbwml/luci-app-mosdns package/mosdns || exit 1

git clone https://github.com/linkease/nas-packages-luci.git package/nas-packages-luci || exit 1
git clone https://github.com/linkease/nas-packages.git package/nas-packages || exit 1
git clone https://github.com/linkease/istore.git package/istore || exit 1
