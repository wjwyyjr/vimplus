# Vimplus 专属中文速查表（Verilog / IC & 通用开发）

> 提示：按 **`,h`** 打开本速查表后，可直接输入 **`/关键词`** 搜索（如 `/对齐`、`/例化`、`/跳转`）；
> 若在编辑时忘记命令，还可直接在命令行执行 **`:LeaderfCommand`** 模糊搜索所有 Vim/插件命令，或按 **`,f`** 调出 LeaderF 面板列表。

---

## 一、Verilog / SystemVerilog & IC/EDA 专属

### 1. 代码导航与 LSP（局部 + Verible LSP）

| 快捷键 | 作用域 | 说明 |
| :--- | :--- | :--- |
| `,u` | Verilog / SV | 跳转到当前模块例化起始行 (`VerilogGotoInstanceStart`) |
| `,i` | Verilog / SV | 跳入光标所在的子模块定义 (`VerilogFollowInstance`) |
| `,o` | Verilog / SV | 从子模块返回上级例化处 (`VerilogReturnInstance`) |
| `,I` | Verilog / SV | 追踪当前端口连接到内部信号 (`VerilogFollowPort`) |
| `,jd` | 全局 (ALE/Verible) | 跳转到信号/模块/变量定义 (`ALEGoToDefinition`) |
| `,jr` | 全局 (ALE/Verible) | 查找信号/模块的所有引用 (`ALEFindReferences`) |
| `,jh` | 全局 (ALE/Verible) | 悬停查看模块端口或类型信息 (`ALEHover`) |
| `gf` / `<C-w>f` | Verilog / SV | 跳转到光标下的 `` `include `` 文件（自动搜索 `../rtl`, `../inc` 等） |
| `%` | 全局 (`vim-matchup`) | 在 `begin/end`、`module/endmodule`、`if/else`、`()` 间跳转 |
| `vi%` / `va%` | 全局 (`vim-matchup`) | 选中当前 `begin...end` / `module...endmodule` 块内部/全部 |

### 2. Automatic-Verilog 自动化辅助

| 快捷键 | 说明 |
| :--- | :--- |
| `,ii` | 自动例化子模块 (`AutoInst`) |
| `,ip` | 自动提取并生成模块参数 (`AutoPara`) |
| `,ipv` | 自动填充模块参数值 (`AutoParaValue`) |
| `,ir` | 自动生成并声明 `reg` 变量 (`AutoReg`) |
| `,iw` | 自动生成并声明 `wire` 变量 (`AutoWire`) |
| `,id` | 自动推导并补全信号声明 (`AutoDef`) |
| `,it` | 打开当前工程 RTL 层次结构树 (`RtlTree`) |
| `,if` | 在当前行插入 Emacs Verilog-Mode 目录注释块 |
| `,al` / `,hd` | 对齐模块信号或生成文件头注释 |
| `,clk` / `,sig` / `,bus` | 快速生成时钟、信号、总线模板 |
| `,blk` / `,neg` / `,inv` | 生成块模板、取反或反转 |
| `,//` / `,/e` | 自动块注释 / 行尾对齐注释 |

### 3. 语法检查、编译与格式化

| 快捷键 | 说明 |
| :--- | :--- |
| `,ck` | 开启 ALE 并立即执行一次异步检查 (`Verilator` + `Verible LSP`) |
| `,ct` | 一键切换 ALE 开启 / 关闭状态 (`ALEToggle`) |
| `,cq` | 关闭 ALE 并清空所有错误标记 (`ALEDisable`) |
| `<A-]>` / `<A-[>` | 跳转到下一个 / 上一个 ALE 报错或警告 |
| `,mc` | 使用 `iverilog -g2012 -Wall` 异步编译当前文件并在 Quickfix 中跳转错误 |
| `,v` | 使用 `verilog-format` 对齐格式化（Normal 整文件 / Visual 仅对齐选中行） |
| `zM` / `zR` | 折叠 / 展开所有例化块、函数、任务与宏定义（`za` 局部切换） |

### 4. RTL 专属代码片段（输入缩写后按 `<Tab>` 展开）

| 缩写 | 说明 |
| :--- | :--- |
| `mod` / `modsv` | 带参数的 Verilog / SystemVerilog 模块骨架 |
| `alff` | 异步复位触发器模板（`.v` 用 `always @`，`.sv` 自动用 `always_ff`） |
| `alpos` | 同步时钟 `always @(posedge clk)` 块 |
| `alcomb` | 组合逻辑块（`.v` 用 `always @(*)`，`.sv` 自动用 `always_comb`） |
| `fsm3` | 经典三段式状态机完整骨架 |
| `forgen` | `genvar` + `generate for` 例化循环骨架 |
| `param` / `lparam` | `parameter` / `localparam` 声明 |
| `tb` | 基础 Testbench 时钟/复位激励骨架 |

> **EDA 文件保护**：`*.sdc` / `*.xdc` / `*.upf` / `*.cpf` 自动按 Tcl 高亮；`*.vcd` / `*.spef` / `*.sdf` / `*.lib` 及超过 **15MB** 的大文件自动关闭耗时语法与撤销特性，防止卡死。

---

## 二、模糊搜索与文件导航（LeaderF）

| 快捷键 | 说明 |
| :--- | :--- |
| `<Tab>` | 模糊搜索当前工程下的文件 |
| `,b` | 模糊搜索并切换已打开的 Buffer |
| `,f` | 打开 LeaderF 所有功能菜单 (`LeaderfSelf`) |
| `,fm` | 搜索最近打开过的历史文件 (`MRU`) |
| `,ff` | 搜索当前文件中的函数 / Verilog 端口与信号 (`LeaderfFunction`) |
| `,ft` / `,fb` | 搜索当前 Buffer / 全部 Buffer 的 Ctags 符号 |
| `,fl` | 模糊搜索当前文件内的任意行 |
| `,fw` | 搜索并切换到任意已打开窗口 |
| `,fr` | 启动 `ripgrep` 交互式全局文本搜索 |
| `,fra` / `,frb` | 搜索光标词（无边界 / 整词匹配，支持 Visual 选区） |
| `,frc` / `,frd` | 按正则搜索光标词（无边界 / 整词匹配，支持 Visual 选区） |

---

## 三、C/C++ 与语义补全（YCM / cpp-mode）

| 快捷键 | 说明 |
| :--- | :--- |
| `,u` / `,i` / `,o` | （非 Verilog 文件）跳至声明 / 跳至定义 / 打开头文件 |
| `,U` | 跳转到函数实现 (`cpp-mode`) |
| `,a` | `.h` 与 `.cpp` 头文件/源文件互切 |
| `,y` / `,p` | 复制函数声明 / 在 `.cpp` 中粘贴生成函数实现 |
| `,ff` | （Note: 当前已被 `LeaderfFunction` 覆盖；修复诊断请执行 `:YcmCompleter FixIt`） |
| `<F5>` | 打开 YCM 诊断错误列表 |

---

## 四、对齐、注释、高亮与文本编辑

### 1. 多列对齐（EasyAlign & Tabular）

| 快捷键 | 说明 |
| :--- | :--- |
| `ga` | **EasyAlign** 多列交互对齐（常用：可视选中多行端口后按 `ga* ` 对齐全部空格列，或 `ga=` 对齐等号） |
| `,l` / `,=` / `,\` | 按 `\|` / `=` / `\` 垂直对齐（支持 Normal/Visual） |
| `,:` / `,;` | 按 `:` / `;` 垂直对齐 |
| `,'` / `,"` / `,_` | 按 `'` / `"` / `-` 垂直对齐 |
| `,''` / `,<Space>` | 按行尾 `'` / 空格对齐 |

### 2. 替换、多色标记与搜索

| 快捷键 | 说明 |
| :--- | :--- |
| `,r` / `,rc` | 交互式替换指定词 / 直接替换光标下单词 (`vim-easy-replace`) |
| `,k` / `,K` | 用随机高对比度颜色标记当前词 / 清除所有已标记单词 (`vim-interestingwords`) |
| `<Space>` | 查找光标所在单词并停留在当前位置 |
| `//` (Visual) | 直接搜索当前选中的文本片段 |
| `,wc` / `<A-2>` | 切换忽略大小写 (`ic!`) / 开关搜索结果高亮 (`hls!`) |
| `,ww` | 切换自动折行 (`wrap!`) |

### 3. 注释、环绕、递增序列与快速移动

| 快捷键 | 说明 |
| :--- | :--- |
| `gcc` / `gcap` | 注释或取消注释当前行 / 当前段落（Visual 下按 `gc`） |
| `ysiw"` / `cs"'` / `ds"` | 添加环绕引号 / 将 `"` 改为 `'` / 删除环绕引号 (`vim-surround`) |
| `:I` / `:II` (列块选中) | 将 `<C-v>` 列选中的数字递增填充（`VisIncr`，编排总线/引脚编号常用） |
| `,ic` | 在当前行上方插入适配当前语言注释符的 80 字符分割线 |
| `,w` | EasyMotion 全屏任意单词快速跳转 |
| `f<字符>` / `t<字符>` | 行内跳转，之后直接再按 `f` 重复下一个 (`clever-f`) |
| `Y` / `D` / `C` + 字母 | 复制/剪切/改写文本到指定字母处 (`vim-edit`) |
| `vif` / `vii` / `vi,` | 选中函数体 / 同缩进块 / 函数参数（`v` 可换为 `d`/`c`/`y`） |

---

## 五、窗口、Buffer、文件树与 Git

| 快捷键 | 说明 |
| :--- | :--- |
| `wm` | 打开 / 关闭左侧 NERDTree 文件目录树 |
| `<C-h>` / `<C-j>` / `<C-k>` / `<C-l>` | 在分屏窗口之间左 / 下 / 上 / 右移动 |
| `,z` | 一键最大化 / 还原当前分屏窗口 (`vim-maximizer`) |
| `<C-p>` / `<C-n>` | 在最近两个 Buffer 间切换 / 切换到下一个 Buffer |
| `,1` ~ `,0` | 按顶部 Airline 标签序号直接跳转到对应 Buffer |
| `,-` / `,+` | 切换到上一个 / 下一个 Airline 标签 |
| `,d` / `,D` | 关闭当前 Buffer / 关闭除当前外的所有 Buffer |
| `,g` / `,G` / `,gg` | 打开仓库提交历史 / 当前文件提交历史 / 当前行历史 (`gv.vim`) |
| `,gs` / `,gd` | 打开 Git 状态面板 / 查看当前文件 `git diff` |

---

## 六、配置、插件与外观管理

| 快捷键 | 说明 |
| :--- | :--- |
| `,h` / `,H` | 打开本速查表 / 查阅光标所在单词的 Vim 官方帮助 |
| `,e` / `,vc` / `,vp` | 编辑 `.vimrc` / `.vimrc.custom.config` / `.vimrc.custom.plugins` |
| `,s` | 立即重新加载 `.vimrc` 使配置生效 |
| `,,i` / `,,u` / `,,c` | 安装插件 / 更新插件 / 清理已注释的插件 |
| `,,y` (Visual) / `,,p` | 复制到系统剪切板 / 从系统剪切板粘贴 |
| `<F2>` | 对整个文件执行自动格式化缩进并回到原光标位置 |
| `<F7>` | 生成或更新文件头作者及版权信息 (`AuthorInfo`) |
| `<F9>` ~ `<F12>` | 上一主题 / 下一主题 / 随机主题 / 查看当前主题名 |
| `<C-M>` | 开关 Markdown 浏览器实时预览 |
| `sh` | 通过 AsyncRun 唤起外部 GNOME 终端运行命令 |

---

## 七、常用 Vim 原生速查

### 1. 批量查找替换与行操作

| 命令 | 说明 |
| :--- | :--- |
| `:%s/old/new/gc` | 全文交互式逐一确认替换 `old` 为 `new` |
| `:10,20s/old/new/g` | 仅在第 10~20 行批量替换 |
| `:g/^\s*$/d` | 删除文件中的所有空行 |
| `:g/pattern/d` / `:v/pattern/d` | 删除所有包含 / 不包含 `pattern` 的行 |
| `:sort` | 对选中行或全文按字典序排序 |
| `qa` ... `q` / `@a` | 录制名为 `a` 的宏 / 回放宏 `a`（`10@a` 重复 10 次） |

### 2. 实用命令行与帮助检索

| 命令 | 说明 |
| :--- | :--- |
| `:LeaderfCommand` | **模糊搜索所有 Vim 与插件命令（忘命令首选）** |
| `:LeaderfHistoryCmd` | 模糊搜索历史执行过的 `:` 命令 |
| `:LeaderfHelp` | 模糊搜索所有 Vim 与插件帮助文档 |
| `:verbose nmap ,` | 查看当前所有 `,` 开头快捷键及其定义文件位置 |
| `:h index` / `:h quickref` | 查看 Vim 官方全键位索引 / 快速参考手册 |
