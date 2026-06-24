# Windows Terminal + Pwsh7 + Starship + Claude Code 极简现代化终端配置指南

> 零基础可操作，约 15 分钟搭建完成。颜值与生产力兼备。

---

## 🧾 前置软件清单

开始前，在目标电脑上装好这四样（均免费）：

| 软件 | 获取方式 | 用途 |
|------|----------|------|
| **Windows Terminal** | 微软商店搜索 "Windows Terminal" 安装 | 终端宿主 |
| **PowerShell 7** | 微软商店搜索 "PowerShell"（黑色图标）安装 | 现代 Shell |
| **Node.js (LTS)** | https://nodejs.org → 下载 LTS 安装包 | Claude Code 运行环境 |
| **Starship** | https://starship.rs → 下载 `starship-x86_64-pc-windows-msvc.msi` 安装 | 高颜值提示符 |

---

## 🔤 第一步：安装 Nerd Font（必须）

如果不做这一步，终端的图标、进度条全都会变成乱码方块。

字体文件已打包在本项目的 `JetBrainsMono/` 目录中，无需额外下载。

1. 打开项目中的 `JetBrainsMono/` 文件夹
2. 全选所有 `.ttf` 文件 → 右键 → **"为所有用户安装"**
3. 装完即生效，无需重启

---

## 🖼️ 第二步：Windows Terminal 外观设置

打开 Windows Terminal，按 `Ctrl + ,` 进入设置界面：

1. 左侧点击 **"PowerShell"**（要展开 + 勾选 pwsh 7 对应的那个配置文件）
2. 切换到 **"外观"** 标签页
3. 修改以下三项：

| 设置项 | 值 |
|--------|-----|
| 字体 | `JetBrainsMono NFM`（或 `JetBrainsMono Nerd Font`） |
| 配色方案 | `One Half Dark`（或其他暗色主题） |
| 背景图片路径 | 选你喜欢的壁纸 |
| 背景图片拉伸模式 | `均匀裁剪 (Uniform to Fill)` |
| 背景图片不透明度 | `10%` ~ `20%`（建议 15%） |
| 背景图片对齐方式 | 居中 |

4. 点击右下角 **"保存"**

---

## ⚡ 第三步：安装 Claude Code

打开终端，执行：

```powershell
npm install -g @anthropic-ai/claude-code
```

装完后验证：

```powershell
claude --version
```

能输出版本号就说明成功了。

---

## 📝 第四步：配置 PowerShell Profile

Profile 文件相当于 Shell 的启动脚本，每次打开终端自动加载 Starship、智能补全、别名。

### 4.1 粘贴 Profile

打开 Profile 文件：

```powershell
notepad $PROFILE
```

如果提示文件不存在，选"是"创建新文件。然后把下面全部内容粘贴进去，保存并关闭：

```powershell
# 1. 挂载 Starship 现代高颜值命令提示符
&starship init powershell --print-full-init | Out-String | Invoke-Expression

# 2. 挂载 PSReadLine 智能历史记录预测补全（像搜索引擎一样盲填历史命令）
Set-PSReadLineOption -PredictionSource History
Set-PSReadLineOption -PredictionViewStyle ListView

# 3. 绑定 Claude Code 的快捷别名（日常只需敲 cc 即可唤醒）
Set-Alias -Name cc -Value claude

# 4. 危险模式缩写 cc! —— 不想敲那一长串 --dangerously-skip-permissions
function Global:cc! { claude --dangerously-skip-permissions @args }
```

> 💡 也可以直接把本项目里的 `Microsoft.PowerShell_profile.ps1` 复制到 `$PROFILE` 对应的路径覆盖。

### 4.2 让 Profile 立即生效

两种方式二选一：

- **方式 A**：关掉终端，重新打开一个（最简单）
- **方式 B**：在当前终端执行 `. $PROFILE` 手动重载

---

## ⌨️ 日常使用

配置完成后，打开终端就可以用了：

| 命令 | 实际执行 | 场景 |
|------|----------|------|
| `cc "你的问题"` | `claude "你的问题"` | 日常使用 |
| `cc! "你的问题"` | `claude --dangerously-skip-permissions "你的问题"` | 跳过权限确认，快速执行 |

### 补全提示

输入历史命令的前几个字符，终端会自动用灰色字提示完整命令，按 `→` 方向键一键补全。

---

## 📁 项目文件说明

| 文件 | 作用 |
|------|------|
| `JetBrainsMono/` | Nerd Font 字体文件（第一步安装用） |
| `Microsoft.PowerShell_profile.ps1` | Profile 模板，可直接复制到目标电脑使用 |
| `README.md` | 本文档（完整配置指南） |

---

## ❓ 常见问题

**Q: 打开终端图标是方块？**
→ 第一步 Nerd Font 没装或没在 Windows Terminal 外观里选对字体。

**Q: 输入 `claude` 提示找不到命令？**
→ Node.js 没装，或装完没重启终端。关掉终端重开再试。

**Q: Starship 没生效？**
→ 确认 Starship 安装包已运行过，Profile 第一行有正确粘贴，然后重开终端。

**Q: 智能补全灰字不出现？**
→ Profile 中 PSReadLine 两行已正确粘贴，且确认你用的是 pwsh 7（不是系统自带的 Windows PowerShell 5）。
