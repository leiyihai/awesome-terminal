# 1. 挂载 Starship 现代高颜值命令提示符
&starship init powershell --print-full-init | Out-String | Invoke-Expression

# 2. 挂载 PSReadLine 智能历史记录预测补全（像搜索引擎一样盲填历史命令）
Set-PSReadLineOption -PredictionSource History
Set-PSReadLineOption -PredictionViewStyle ListView

# 3. 绑定 Claude Code 的快捷别名（日常只需敲 cc 即可唤醒）
Set-Alias -Name cc -Value claude

# 4. 危险模式缩写 cc! —— 不想敲那一长串 --dangerously-skip-permissions
function Global:cc! { claude --dangerously-skip-permissions @args }
