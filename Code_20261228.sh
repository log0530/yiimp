#!/bin/bash
# 修改版：移除序列号上传 + 服务器校验，直接执行绕过流程

echo "===== Start MDM Bypass ====="

# 挂载系统&数据分区（恢复模式下才会正常工作）
diskutil mountVolume /Volumes/Macintosh\ HD
diskutil mountVolume /Volumes/Macintosh\ HD\ -\ Data

# 写入hosts屏蔽DEP域名
cat >> /Volumes/Macintosh\ HD/etc/hosts <<EOL
0.0.0.0 deviceenrollment.apple.com
0.0.0.0 mdmenrollment.apple.com
0.0.0.0 iprofiles.apple.com
EOL

# 创建本地用户（示例账号：MacBook，密码 123456，按需改）
dscl -f /Volumes/Macintosh\ HD\ -\ Data/private/var/db/dslocal/nodes/Default . create /Users/MacBook
dscl -f /Volumes/Macintosh\ HD\ -\ Data/private/var/db/dslocal/nodes/Default . create /Users/MacBook UserShell /bin/zsh
dscl -f /Volumes/Macintosh\ HD\ -\ Data/private/var/db/dslocal/nodes/Default . create /Users/MacBook RealName "MacBook"
dscl -f /Volumes/Macintosh\ HD\ -\ Data/private/var/db/dslocal/nodes/Default . create /Users/MacBook UniqueID 501
dscl -f /Volumes/Macintosh\ HD\ -\ Data/private/var/db/dslocal/nodes/Default . create /Users/MacBook PrimaryGroupID 20
dscl -f /Volumes/Macintosh\ HD\ -\ Data/private/var/db/dslocal/nodes/Default . create /Users/MacBook NFSHomeDirectory /Users/MacBook
dscl -f /Volumes/Macintosh\ HD\ -\ Data/private/var/db/dslocal/nodes/Default . passwd /Users/MacBook 123456

# 标记SetupDone，跳过设置助理
touch /Volumes/Macintosh\ HD\ -\ Data/private/var/db/.AppleSetupDone

# 清除云配置标记
rm -rf /Volumes/Macintosh\ HD/var/db/ConfigurationProfiles/Settings/.cloudConfig*

echo "===== Bypass Script Finished ====="