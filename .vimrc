"   .  . .  .  . .  . S@t.. .  .  . .  .  . .  .  . .  .  . .  .  . .  .  . .  .  . .  .  . .  .  . .  .  . .  .  . .  ..
"    .     ..t%SXSS%:;t.X8S% .   .      .       .       .       .       .       .       .       .       .       .       .
"      . %St8;8:X;8:8:8%8;%%:@S:    . .    . .    ....    .  .    .  .    .  .    .  .    .  .    .  .    .  .    .  ....
"  .    8: %.;t;S;%@88:X.8X8%;8S t@@%   .  %@@t  .X88X .      .       .   %@@@@@@@@@X:  .     .       .       .       .  
"    ..X.;X%8t8%8ttX.88;8.8%:;% ;8:SX%.   SX.8S.  St88:  .  .   .  .    ..XS.@%SSS88S@:. X@@%  . . .    .  .    .  ......
"   . X;:;8SS888;8tt;8:8:8; t:t8S 8:Xt.  :8888: .%888:.  .SSSSSSSSSSS%:  .S888t   @@8X: .%.88  .SSt  .:SS;  .%SSSSSSSS%. 
"    :t8 :;X8S;8.8S;8S.8.t8:%8XS.. S8.8:.S8;8;  :@;@88 . S:88 X.88@88:@t..%S.  .. X;8@: :%:;8. X%:X;. 8;.;  %S8@XXSXSS8..  "  .t88; X;8S8888;8S8t 8S88SSStt:. @.%8St;@8X  . t .8S   S:88:%888%;8t8:..S.S@%SSS8S88t .% @;  X:.X.  88t :.t@t8@ .......
"  8; :888XSStS;88;88X%;;tt::;;8@ ..%X88:88Xt    .S@.::. S@8% X8.@;S888X .%;88SSSS.SX.:. 8S88: @;88t. 8.S8  t;@8@88@88S..
"  S. :tX: ;%8S8 : .::. %8t  %S 8.  @88t8 8t.  . . .@8;  8888 @@%S;t8.8S .:SX8; .:.... . S8; ..8888:..8:8@: ;St@@888.@@..
"    :8:;888888 .; .     8%8@       .8X.@8X  .    X%8@  .t@8S X88X:%888X .@8@8t  ..  .   SX%X .X;;S@%tS8; ;..SttSXS8888S.
"    t.8XX;;8X% XX.  .    %8X8;   . :tX8@t     .  t8X8:  %@@S X8@@:t8tXt...:%t..       . X:8X  X8@@88@888t. %88t888 888t.
"  .    :8;S: . S@.       t8;8:: .   .;:;. . .   .%@%:   t%%; .%%;..: t. .;  :  . . .    %;8.  ;X;X%.:.: t  ;t  ;:: :t;..
"     :%@t%8   88.  .  .  :: . ..   .   .          .   . ..  .      ..   .    .       . . ... .   . .   .        ..      
"      .. 8888   ..      ...   . .    .   .  . .     .   ..    .  .    .        .   .   . ..    .  .  .   .  . .     ....
"
" Author: chxuan <787280310@qq.com>
" Repository: https://github.com/chxuan/vimplus
" Create Date: 2016-04-10
" License: MIT

"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
" 通用设置
"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
let mapleader = ","             " 定义 <leader> 前缀键为逗号
if has('vim_starting')
    set nocompatible
    filetype plugin indent on
    syntax enable
    set number                  " 启动时显示行号，重载保留各窗口的设置
endif
set noeb                        " 关闭操作错误时的声音/闪烁提示
set t_Co=256                    " 终端模式下开启 256 色支持
set cmdheight=2                 " 设置底部命令行区域高度为 2 行
set showcmd                     " 在右下角显示已输入但未完成的命令或选中行数
set ruler                       " 在状态栏右下角始终显示当前光标行列位置
set laststatus=2                " 始终显示底部状态栏（即使只有单个窗口）
set cursorline                  " 高亮显示光标所在当前行
set whichwrap+=<,>,h,l          " 允许方向键和 h/l 在行首行尾跨行移动
set ttimeoutlen=20              " 设置键码超时时间（ms），兼顾 <ESC> 响应与终端序列完整
set virtualedit=block,onemore   " 块选择及普通模式下允许光标移至行尾字符之后
set signcolumn=yes              " 始终显示左侧符号标记列（避免 ALE/YCM 图标引起代码左右抖动）
set noshowmode                  " 隐藏左下角冗余的 -- INSERT -- 模式提示（已有 Airline 展示）
set pumheight=12                " 限制自动补全候选弹窗最多显示 12 行
set fillchars+=vert:│,fold:·    " 使用纤细制表竖线作为分屏分割线，提升多窗口质感
" set cursorcolumn              " 高亮显示光标所在当前列
if has("termguicolors")
    set termguicolors           " 开启真彩色（24-bit True Color）支持
endif
set autochdir                   " 自动将当前工作目录切换至正在编辑的文件所在目录
set splitright                  " 垂直分屏时新窗口放在右侧

"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
" 代码缩进和排版
"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
" 只更新缩进默认值，保留当前文件的局部缩进设置
setglobal autoindent                  " 新行继承上一行的缩进对齐方式
setglobal cindent                     " 启用 C/C++ 风格的精准自动缩进
setglobal cinoptions=g0,:0,N-s,(0     " 自定义 C/C++ 作用域/case/namespace 等细节缩进规则
setglobal smartindent                 " 根据代码语法结构智能调整缩进
setglobal expandtab                   " 插入模式下将 Tab 制表符自动转换为空格
setglobal tabstop=4                   " 设置一个 Tab 字符在显示时占用的空格宽度为 4
setglobal shiftwidth=4                " 设置自动缩进（>> / << / =）每次移动的空格数为 4
setglobal softtabstop=4               " 设置退格/Tab 键单次处理的连续空格数为 4
set smarttab                          " 在行首按 Tab/Backspace 时按 shiftwidth 宽度增减缩进
set nowrap                            " 禁止超长行自动折行显示
set backspace=indent,eol,start        " 允许在插入模式下用退格键删除缩进、换行符及起始前内容
set sidescroll=10                     " 水平滚屏时每次横向移动 10 个字符
set nofoldenable                      " 打开文件时默认禁用代码折叠
set scrolloff=5                       " 光标距窗口上/下边缘不足5行时自动滚动

"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
" 代码补全
"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
set wildmenu                    " 命令行模式下按 Tab 开启增强候选菜单补全
set completeopt-=preview        " 自动补全时不弹出额外的预览分割窗口

"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
" 搜索设置
"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
set hlsearch                    " 高亮显示所有匹配的搜索结果
set incsearch                   " 输入搜索词时实时增量定位到匹配位置
set ignorecase                  " 搜索时默认忽略英文字母大小写
set smartcase                   " 当搜索词包含大写字母时，自动切换为大小写敏感
set wrapscan                    " 搜索到文件末尾后自动折返从文件开头继续查找

"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
" 缓存与文件安全设置
"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
set nobackup                    " 覆盖写入文件时不生成 ~ 备份文件
set noswapfile                  " 禁止生成 .swp 交换临时文件
set autoread                    " 文件在 Vim 外部被修改时自动重新载入
set autowrite                   " 切换缓冲区或执行外部命令时自动保存修改
set confirm                     " 退出未保存或操作只读文件时弹出确认提示
set undofile                    " 持久化撤销历史到文件(跨会话可undo)，比不备份更稳
set undodir=~/.vim/undodir      " 撤销历史存放目录
set nowritebackup               " 写文件前不生成备份(结合nobackup即完全不产生备份文件)
if !isdirectory(expand('~/.vim/undodir'))
    call mkdir(expand('~/.vim/undodir'), 'p')
endif

"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
" 编码与语言设置
"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
set langmenu=zh_CN.UTF-8                                 " 设置 GUI 菜单栏语言为简体中文 UTF-8
set helplang=cn                                          " 优先显示中文帮助文档（若已安装）
set termencoding=utf-8                                   " 设置终端输出使用的字符编码
set encoding=utf8                                        " 设置 Vim 内部缓冲区统一使用 UTF-8 编码
set fileencodings=utf8,ucs-bom,gbk,cp936,gb2312,gb18030  " 打开文件时按顺序自动探测编码格式

"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
" GVim / MacVim 图形界面设置
"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
if has("gui_running")
    let system = system('uname -s')                              " 获取当前操作系统名称以区分字体配置
    if system == "Darwin\n"
        set guifont=Droid\ Sans\ Mono\ Nerd\ Font\ Complete:h18  " macOS 下 GUI 字体及字号
    else
        " set guifont=DejaVuSansM\ Nerd\ Font\ 10
        " set guifont=DroidSansM\ Nerd\ Font\ 10
        " set guifont=FiraCode\ Nerd\ Font\ Mono\ 10
        " set guifont=Hack\ Nerd\ Font\ 10
        " set guifont=Agave\ Nerd\ Font\ Mono\ Regular\ 13
        " set guifont=AnonymicePro\ Nerd\ Font\ Mono\ 13
        set guifont=RecMonoSmCasual\ Nerd\ Font\ Mono\ 11        " Linux 下 GUI 等宽 Nerd 字体
    endif
    set guioptions-=m                                            " 隐藏 GUI 顶部菜单栏
    set guioptions-=T                                            " 隐藏 GUI 顶部工具栏
    set guioptions-=L                                            " 隐藏垂直分屏时的左侧滚动条
    set guioptions-=r                                            " 隐藏右侧滚动条
    set guioptions-=b                                            " 隐藏底部横向滚动条
    set guioptions-=e                                            " 使用 Vim 绘制的标签栏，交给 Airline 渲染
    set showtabline=2                                            " 重载配置后仍显示顶部标签栏
    " set guicursor=n-v-c:ver5                                   " 备用：普通/可视模式使用竖线光标
    " set guicursor+=a:blinkon0                                  " 设置光标不闪烁
    if has('vim_starting')                                       " 仅在启动时设置窗口位置和大小
        winpos 1919 41
        set lines=68 columns=136
    endif
    " 为 interestingwords 插件配置多色高亮调色板
    let g:interestingWordsGUIColors = ['#8CCBEA', '#A4E57E', '#FFDB72', '#FF7272', '#FFB3FF', '#9999FF']
endif

"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
" 卸载默认插件 UnPlug 命令定义
"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
function! s:deregister(repo)
  let repo = substitute(a:repo, '[\/]\+$', '', '')
  let name = fnamemodify(repo, ':t:s?\.git$??')
  call remove(g:plugs, name)
endfunction
command! -nargs=1 -bar UnPlug call s:deregister(<args>)

"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
" 插件管理列表 (vim-plug)
"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
" 禁用 vim-polyglot 中与专用插件冲突的语言包（使用专用 verilog/c/cpp/python 插件，并防止 vlang 抢占 *.v）
let g:polyglot_disabled = ['v', 'vlang', 'verilog', 'systemverilog', 'c', 'cpp', 'python']

" 插件列表只在启动时初始化，避免重载时重复注册插件和文件类型事件
if has('vim_starting')
call plug#begin('~/.vim/plugged')

" Vimplus 基础核心插件
Plug 'chxuan/cpp-mode', {'for': 'cpp'}                            " C/C++ 辅助增强（函数跳转、头源文件切换等）
Plug 'chxuan/vim-edit'                                            " 增强整行复制/删除/修改快捷命令
Plug 'chxuan/change-colorscheme'                                  " 快捷键循环/随机切换配色主题
Plug 'rafi/awesome-vim-colorschemes'                              " 精选 Vim 配色方案集合
Plug 'chxuan/prepare-code'                                        " 新建源码文件时自动填充模板框架
Plug 'chxuan/vim-buffer'                                          " 缓冲区快速切换与关闭增强
Plug 'chxuan/vimplus-startify'                                    " Vim 启动欢迎页与最近文件列表
Plug 'ervandew/supertab'                                          " 使用 <Tab> 键触发补全（配合 UltiSnips 与 YCM）
Plug 'Valloric/YouCompleteMe', {'do': 'python3 ./install.py'}     " 语义级代码自动补全、跳转与诊断引擎
Plug 'Yggdroot/LeaderF', {'do': ':LeaderfInstallCExtension'}      " 异步模糊查找工具（文件/函数/Buffer/rg 全局搜索）
Plug 'easymotion/vim-easymotion'                                  " 屏幕内任意位置快速跳转定位
Plug 'haya14busa/incsearch.vim'                                   " 增强版增量实时搜索高亮提示
Plug 'LunarWatcher/auto-pairs'                                    " 括号、引号自动成对补全与智能回删
Plug 'preservim/nerdtree', {'on': 'NERDTreeToggle'}               " 侧边栏项目文件目录树浏览器
Plug 'tiagofumo/vim-nerdtree-syntax-highlight'                    " 为 NERDTree 不同文件类型提供语法色彩区分
Plug 'Xuyuanp/nerdtree-git-plugin'                                " 在 NERDTree 目录树中展示 Git 文件状态图标
Plug 'godlygeek/tabular'                                          " 代码按指定符号或空格垂直对齐插件
Plug 'tpope/vim-fugitive'                                         " 强大的 Vim 内置 Git 集成工具
Plug 'tpope/vim-surround'                                         " 快速增、删、改引号/括号/标签等成对环绕符
Plug 'preservim/nerdcommenter'                                    " 多语言快速批量注释与反注释
Plug 'tpope/vim-repeat'                                           " 让 `.` 重复命令完美支持各类插件操作
Plug 'tpope/vim-endwise'                                          " 自动补全代码块结束关键字（如 if/end 等）
Plug 'octol/vim-cpp-enhanced-highlight', {'for': 'cpp'}           " 增强 C++ 类、模板及标准库语法高亮
Plug 'vim-airline/vim-airline'                                    " 底部状态栏与顶部 Buffer 标签栏美化插件
Plug 'vim-airline/vim-airline-themes'                             " Airline 状态栏配套主题合集
Plug 'ryanoasis/vim-devicons'                                     " 为目录树、状态栏及起始页提供 Nerd Font 图标
Plug 'junegunn/vim-slash'                                         " 搜索移动后自动清除高亮并闪烁提示当前位置
Plug 'junegunn/gv.vim', {'on': ['GV', 'GV!']}                     " Vim 内置 Git 提交历史图形化查看器
Plug 'kana/vim-textobj-user'                                      " 自定义文本对象基础依赖框架
Plug 'kana/vim-textobj-indent'                                    " 按缩进层级选择文本对象（vii / vai）
Plug 'kana/vim-textobj-syntax'                                    " 按语法高亮块选择文本对象
Plug 'kana/vim-textobj-function'                                  " 按函数体选择文本对象（vif / vaf）
Plug 'sgur/vim-textobj-parameter'                                 " 按函数参数选择文本对象（vi, / va,）
Plug 'Shougo/echodoc.vim'                                         " 插入模式在命令行实时回显当前函数参数签名
Plug 'terryma/vim-smooth-scroll'                                  " 半页/整页滚动平滑动画效果
Plug 'rhysd/clever-f.vim'                                         " 增强行内 f/F/t/T 查找，直接按 f/F 连续跳转
Plug 'vim-scripts/indentpython.vim'                               " 遵循 PEP8 规范的 Python 智能缩进

" 个人扩展与 IC/EDA 专用插件
Plug 'itchyny/vim-cursorword'                                                                              " 自动下划线高亮光标下相同的单词
Plug 'morhetz/gruvbox'                                                                                     " 经典复古暖色调配色主题
Plug 'skywind3000/vim-dict'                                                                                " 常见编程语言关键字字典补全库
Plug 'wjwyyjr/verilog_systemverilog.vim', { 'for' : ['verilog', 'systemverilog'] }                         " Verilog/SV 语法、缩进与例化跳转
Plug 'lfv89/vim-interestingwords'                                                                          " 同时用多种颜色高亮标记多个关键词便于查错
Plug 'skywind3000/asyncrun.vim'                                                                            " 异步执行外部命令并在终端或 Quickfix 输出
Plug 'SirVer/ultisnips'                                                                                    " 高效可扩展的代码片段（Snippet）引擎
Plug 'honza/vim-snippets'                                                                                  " 多语言通用代码模板片段库
Plug 'vim-scripts/VisIncr'                                                                                 " 列块选中数字/字母自动递增序列生成（总线/引脚编号利器）
Plug 'wjwyyjr/automatic-verilog'                                                                           " Verilog 自动化辅助（自动例化/连线/声明/RTL 结构树）
Plug 'kqito/vim-easy-replace'                                                                              " 快捷的交互式单词/选区替换工具
Plug 'iamcco/mathjax-support-for-mkdp'                                                                     " Markdown 预览的 MathJax 数学公式渲染支持
Plug 'iamcco/markdown-preview.nvim', { 'do': { -> mkdp#util#install() }, 'for': ['markdown', 'vim-plug']}  " Markdown 浏览器实时预览
Plug 'sainnhe/everforest'                                                                                  " 护眼森林绿系配色主题（当前默认）
Plug 'sheerun/vim-polyglot'                                                                                " 综合多语言语法支持合集
Plug 'dense-analysis/ale'                                                                                  " 异步代码检查与诊断引擎（支持 Verilator / Verible LSP）
Plug 'Vim-Geek/largefile.vim'                                                                              " 超大文件自动降级耗时特性防止卡死
Plug 'kingmilian/AuthorInfo'                                                                               " 一键生成与更新源码文件头作者及版权注释
Plug 'andymass/vim-matchup'                                                                                " 增强版代码块匹配高亮与跳转（替代内置 matchit）
Plug 'junegunn/vim-easy-align'                                                                             " 多列代码/端口/注释交互式快速对齐工具
Plug 'liuchengxu/vim-which-key'                                                                            " 按下前缀键停顿后弹出中文分组快捷键提示面板
Plug 'szw/vim-maximizer'                                                                                   " 一键最大化/还原当前分屏窗口
Plug 'Yggdroot/indentLine'                                                                                 " 显示淡淡的缩进竖向参考线（辅助对齐深层代码块）

" 个人定制配置仓库
Plug 'wjwyyjr/wj-vim-settings'                                    " 个人自定义函数、分割线与 Verilog 格式化配置

" 加载用户自定义插件列表
if filereadable(expand($HOME . '/.vimrc.custom.plugins'))
    source $HOME/.vimrc.custom.plugins
endif

call plug#end()
endif

" vim-matchup 配置（支持 % 跳转 begin/end、module/endmodule 并高亮匹配块，替代 matchit.vim）
let g:matchup_matchparen_offscreen = {'method': 'popup'}  " 匹配块超出屏幕时通过浮窗预览首行上下文
let g:matchup_matchparen_deferred  = 1                    " 延迟高亮匹配关键字，保证大文件移动流畅

"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
" 基础快捷键与配置管理
"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
" 快速打开编辑 .vimrc 及用户自定义配置文件
nnoremap <leader>e  :edit $MYVIMRC<CR>
nnoremap <leader>vc :edit ~/.vimrc.custom.config<CR>
nnoremap <leader>vp :edit ~/.vimrc.custom.plugins<CR>

" 只读打开 vimplus 帮助文档
nnoremap <leader>h :view +let\ &l:modifiable=0 ~/vimplus/help.md<CR>

" 查阅当前光标所在单词的 Vim 内置帮助
nnoremap <leader>H :execute ":help " . expand("<cword>")<CR>

" 立即重新加载 .vimrc 使配置生效
nnoremap <leader>s :source $MYVIMRC<CR>

" vim-plug 插件安装、更新与清理快捷键
nnoremap <leader><leader>i :PlugInstall<CR>
nnoremap <leader><leader>u :PlugUpdate<CR>
nnoremap <leader><leader>c :PlugClean<CR>

" 分屏窗口之间使用 Ctrl + hjkl 快速移动光标
nnoremap <c-j> <c-w>j
nnoremap <c-k> <c-w>k
nnoremap <c-h> <c-w>h
nnoremap <c-l> <c-w>l

" 可视模式复制选中内容至系统剪切板 / 普通模式从系统剪切板粘贴
vmap <leader><leader>y "+y
nnoremap <leader><leader>p "+p

" 打开文件时自动恢复到上次关闭时的光标所在行（排除 Git commit 信息文件）
augroup RestoreCursorPos
    autocmd!
    autocmd BufReadPost * if line("'\"") > 1 && line("'\"") <= line("$") && &filetype !~# 'commit' | execute "normal! g'\"" | endif
augroup END

"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
" 主题配色与 Airline 状态栏
"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
set background=dark                                             " 设置深色背景模式
" set background=light                                          " 备用：浅色背景模式
" let g:onedark_termcolors = 256
" colorscheme onedark
" colorscheme gruvbox
" colorscheme badwolf
" colorscheme OceanicNext
" colorscheme happy_hacking
" colorscheme default
let g:everforest_background         = 'medium'                  " Everforest 对比度 (hard / medium / soft)
let g:everforest_better_performance = 1                         " 开启 Everforest 性能优化（大文件下更流畅）
colorscheme everforest                                          " 启用 everforest 作为默认配色主题
highlight default link Method Function                          " 为 NERDTree Git 的 Clean 状态提供缺省前景色

" 仅当前活动窗口显示 cursorline，多窗口分屏时一眼识别焦点位置
augroup ActiveWinCursorLine
    autocmd!
    autocmd WinEnter,BufWinEnter * setlocal cursorline
    autocmd WinLeave             * setlocal nocursorline
augroup END

" indentLine 缩进参考线配置
let g:indentLine_char            = '│'                          " 使用纤细竖线作为缩进参考线
let g:indentLine_concealcursor   = ''                           " 光标所在行不触发 conceal 隐藏（如引号不消失）
let g:indentLine_fileTypeExclude = ['startify', 'nerdtree', 'help', 'markdown', 'json', 'which_key']

" Airline 状态栏配置
let g:airline_theme                         = 'everforest'      " 与主配色同步的 Airline 状态栏主题
let g:airline_powerline_fonts               = 1                 " 启用 Powerline/Nerd Font 箭头符号
let g:airline#extensions#tabline#enabled    = 1                 " 启用顶部 Tabline 显示所有已打开的 Buffer
let g:airline#extensions#tabline#formatter  = 'unique_tail'     " 标签栏精简显示文件名（仅重名时补充父目录）
if !exists('g:airline_symbols')
    let g:airline_symbols = {}
endif
let g:airline_left_sep                      = ''               " 状态栏左侧主分隔符
let g:airline_left_alt_sep                  = ''               " 状态栏左侧次分隔符
let g:airline_right_sep                     = ''               " 状态栏右侧主分隔符
let g:airline_right_alt_sep                 = ''               " 状态栏右侧次分隔符

let g:airline#extensions#tabline#buffer_idx_mode = 1          " 为顶部 Buffer 标签显示数字编号

" 通过 <leader>+数字快速切换对应编号的 Buffer，或使用 -/+ 前后切换
nmap <leader>1 <Plug>AirlineSelectTab1
nmap <leader>2 <Plug>AirlineSelectTab2
nmap <leader>3 <Plug>AirlineSelectTab3
nmap <leader>4 <Plug>AirlineSelectTab4
nmap <leader>5 <Plug>AirlineSelectTab5
nmap <leader>6 <Plug>AirlineSelectTab6
nmap <leader>7 <Plug>AirlineSelectTab7
nmap <leader>8 <Plug>AirlineSelectTab8
nmap <leader>9 <Plug>AirlineSelectTab9
nmap <leader>0 <Plug>AirlineSelectTab0
nmap <leader>- <Plug>AirlineSelectPrevTab
nmap <leader>+ <Plug>AirlineSelectNextTab

"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
" 常用编辑插件配置
"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
" auto-pairs 自动括号配对
let g:AutoPairsCompatibleMaps     = 1           " 保持与 Vim 原生快捷键兼容
let g:AutoPairsFlyMode            = 0           " 关闭 FlyMode，避免越界跳过成对括号误判
let g:AutoPairsMapBS              = 1           " 退格键同时删除空括号对
let g:AutoPairsMultilineBackspace = 1           " 支持跨行删除成对空白括号

" cpp-mode：C/C++ 代码辅助（复制粘贴块、跳至函数实现、头源文件切换、格式化、TryCatch 生成）
nnoremap <leader>y            :CopyCode<CR>
nnoremap <leader>p            :PasteCode<CR>
nnoremap <leader>U            :GoToFunImpl<CR>
nnoremap <silent> <leader>a   :Switch<CR>
nnoremap <leader><leader>fp   :FormatFunParam<CR>
nnoremap <leader><leader>if   :FormatIf<CR>
nnoremap <leader><leader>t dd :GenTryCatch<CR>
xnoremap <leader><leader>t d  :GenTryCatch<CR>

" change-colorscheme：F9 上一个主题 / F10 下一个主题 / F11 随机主题 / F12 查看当前主题名
nnoremap <silent> <F9>        :PreviousColorScheme<CR>
inoremap <silent> <F9> <esc>  :PreviousColorScheme<CR>
nnoremap <silent> <F10>       :NextColorScheme<CR>
inoremap <silent> <F10> <esc> :NextColorScheme<CR>
nnoremap <silent> <F11>       :RandomColorScheme<CR>
inoremap <silent> <F11> <esc> :RandomColorScheme<CR>
nnoremap <silent> <F12>       :ShowColorScheme<CR>
inoremap <silent> <F12> <esc> :ShowColorScheme<CR>

" prepare-code 代码模板路径配置
let g:prepare_code_plugin_path = expand($HOME . "/.vim/plugged/prepare-code")  " 指定模板目录位置

" vim-buffer 缓冲区快捷切换与关闭（Ctrl-p 在最近两个 Buffer 间切换，Ctrl-n 下一 Buffer，,d 关闭，,D 仅保留当前）
" nnoremap <silent> <c-p>     :PreviousBuffer<CR>
nnoremap <silent> <c-p>     <C-^>
nnoremap <silent> <c-n>     :NextBuffer<CR>
nnoremap <silent> <leader>d :CloseBuffer<CR>
nnoremap <silent> <leader>D :BufOnly<CR>

" vim-edit 整行文本操作增强（Y 复制当前行，D 删除，C 修改）
nnoremap Y :CopyText<CR>
nnoremap D :DeleteText<CR>
nnoremap C :ChangeText<CR>
" nnoremap <leader>r :ReplaceTo<space>

"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
" NERDTree 文件目录树配置
"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
" 使用 wm 快速开关当前目录树窗口
nnoremap <silent> wm :NERDTreeToggle .<CR>

let g:NERDTreeFileExtensionHighlightFullName = 1  " 按扩展名高亮完整文件名
let g:NERDTreeExactMatchHighlightFullName    = 1  " 精确匹配时高亮完整文件名
let g:NERDTreePatternMatchHighlightFullName  = 1  " 正则匹配时高亮完整文件名
let g:NERDTreeHighlightFolders               = 1  " 开启文件夹高亮
let g:NERDTreeHighlightFoldersFullName       = 1  " 高亮完整文件夹名称
let g:NERDTreeDirArrowExpandable             = '' " 隐藏可展开文件夹左侧箭头（由图标插件接管）
let g:NERDTreeDirArrowCollapsible            = '' " 隐藏可折叠文件夹左侧箭头
" let g:NERDTreeDirArrowExpandable           = '▷'
" let g:NERDTreeDirArrowCollapsible          = '▼'
let g:NERDTreeShowHidden                     = 0  " 默认不显示以 . 开头的隐藏文件
" let NERDTreeQuitOnOpen                     = 1  " 打开文件后不自动关闭目录树
let NERDTreeMinimalUI                        = 1  " 使用精简界面（隐藏顶部提示说明行）
let NERDTreeChDirMode                        = 2  " 更改目录树根目录时同步切换 Vim 工作目录

" 切换文件时自动在已打开的 NERDTree 窗口中定位高亮当前文件
function! UpdateNERDTree() abort
    if &buftype !=# '' || !exists('t:NERDTreeBufName') || get(t:, 'treeSyncBusy', 0)
        return
    endif
    let tree = bufwinid(t:NERDTreeBufName)
    if tree == -1
        return
    endif
    let path = expand('%:p')
    " 手动移动目录树光标或刷新树后，允许重新定位同一文件
    let state = [path, getcurpos(tree)[1], getbufvar(t:NERDTreeBufName, 'changedtick')]
    if empty(path) || getwinvar(tree, 'lastTreeSync', []) ==# state || !filereadable(path)
        return
    endif
    let origin = win_getid()
    let t:treeSyncBusy = 1
    try
        NERDTreeFind
        call setwinvar(tree, 'lastTreeSync', [path, getcurpos(tree)[1], getbufvar(t:NERDTreeBufName, 'changedtick')])
    finally
        call win_gotoid(origin)
        let t:treeSyncBusy = 0
    endtry
endfunction

augroup NERDTreeAutocmds
    autocmd!
    autocmd BufEnter * if (winnr("$") == 1 && exists("b:NERDTree") && b:NERDTree.isTabTree()) | q | endif
    autocmd BufEnter * call UpdateNERDTree()
augroup END

" nerdtree-git-plugin：目录树中各 Git 状态的对应图标
let g:NERDTreeGitStatusIndicatorMapCustom = {
            \ "Modified"  : "M",
            \ "Staged"    : "A",
            \ "Untracked" : "✭",
            \ "Renamed"   : "R",
            \ "Unmerged"  : "U",
            \ "Deleted"   : "D",
            \ "Dirty"     : "✗",
            \ "Clean"     : "✔︎",
            \ 'Ignored'   : 'I',
            \ "Unknown"   : "?"
            \ }

"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
" YouCompleteMe (YCM) 语义补全与标签设置
"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
" let g:ycm_server_python_interpreter                   = '/usr/bin/python2.7'
let g:ycm_confirm_extra_conf                            = 0    " 加载 .ycm_extra_conf.py 时无需弹窗确认
let g:ycm_error_symbol                                  = '✗'  " 左侧边栏错误诊断标识符号
let g:ycm_warning_symbol                                = '✹'  " 左侧边栏警告诊断标识符号
let g:ycm_seed_identifiers_with_syntax                  = 1    " 将当前语言语法关键字加入补全种子词库
let g:ycm_complete_in_comments                          = 1    " 允许在注释内部触发补全
let g:ycm_complete_in_strings                           = 1    " 允许在字符串内部触发补全
let g:ycm_collect_identifiers_from_comments_and_strings = 1    " 从注释和字符串中收集标识符用于补全
let g:ycm_collect_identifiers_from_tags_files           = 1    " 结合 ctags 索引文件中的符号参与补全

" 配置各语言触发语义补全的前置字符规则
let g:ycm_semantic_triggers                             = {
            \   'c' : ['->', '.','re![_a-zA-z0-9]'],
            \   'objc' : ['->', '.', 're!\[[_a-zA-Z]+\w*\s', 're!^\s*[^\W\d]\w*\s',
            \             're!\[.*\]\s'],
            \   'ocaml' : ['.', '#'],
            \   'cpp,objcpp' : ['->', '.', '::','re![_a-zA-Z0-9]'],
            \   'perl' : ['->'],
            \   'php' : ['->', '::'],
            \   'cs,java,javascript,typescript,d,python,perl6,scala,vb,elixir,go' : ['.'],
            \   'ruby' : ['.', '::'],
            \   'lua' : ['.', ':'],
            \   'erlang' : [':'],
            \ }

" YCM 代码导航与修复快捷键（,u 声明 / ,i 定义 / ,o 头文件 / ,jf 自动修复 / ,jD 详细诊断 / F5 诊断列表）
nnoremap <leader>u  :YcmCompleter GoToDeclaration<CR>
nnoremap <leader>i  :YcmCompleter GoToDefinition<CR>
nnoremap <leader>o  :YcmCompleter GoToInclude<CR>
let g:ycm_key_detailed_diagnostics = ''  " 保留 ,d 关闭缓冲区
nnoremap <leader>jD :YcmShowDetailedDiagnostic<CR>
nnoremap <leader>jf :YcmCompleter FixIt<CR>
nmap     <F5>       :YcmDiags<CR>

" 向上级目录递归查找 ctags 生成的符号索引文件
set tags=./tags;,tags

"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
" 搜索与快速跳转插件
"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
" incsearch.vim：增强增量搜索与保持定位
map /  <Plug>(incsearch-forward)
map ?  <Plug>(incsearch-backward)
map g/ <Plug>(incsearch-stay)

" vim-easymotion：智能大小写并绑定 <leader>w 进行全屏快速跳词
let g:EasyMotion_smartcase = 1                  " 跳转标签匹配开启智能大小写敏感
map  <leader>w <Plug>(easymotion-bd-w)
nmap <leader>w <Plug>(easymotion-overwin-w)

"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
" LeaderF 模糊搜索配置
"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
let g:Lf_ShortcutF            = "<tab>"                        " 绑定 <Tab> 快速启动文件名模糊搜索
let g:Lf_Ctags                = expand('~/.local/bin/ctags')   " 使用支持 SystemVerilog 的 Universal Ctags
let g:Lf_WorkingDirectoryMode = 'AF'                           " 优先依据项目根目录标识确定搜索根路径
let g:Lf_WindowHeight         = 0.30                           " 搜索弹窗高度占当前窗口比例（30%）
let g:Lf_UseCache             = 0                              " 关闭文件列表缓存，确保实时反映目录新增/删除文件
let g:Lf_ShowRelativePath     = 0                              " 列表中仅显示文件名或精简路径（不显示完整相对路径）
let g:Lf_HideHelp             = 1                              " 默认隐藏 LeaderF 窗口顶部帮助提示文字
" let g:Lf_PreviewResult      = {'Function':0, 'Colorscheme':1}

" 识别项目工程根目录的标记文件或目录（包含 IC 设计常用的 rtl / scr）
let g:Lf_RootMarkers          = ['filelist.f', '.git', '.svn', '.hg', '.project', '.root', 'rtl', 'scr']

" 忽略版本控制目录及二进制/临时编译产物
let g:Lf_WildIgnore           = {
            \ 'dir': ['.svn','.git','.hg','.vscode','.wine','.deepinwine','.oh-my-zsh','simv.daidir','csrc','verdiLog','novasLog','xcelium.d','INCA_libs','DVEfiles','__pycache__'],
            \ 'file': ['*.sw?','~$*','*.bak','*.exe','*.o','*.so','*.py[co]','*.fsdb','*.vcd','*.vpd','*.wlf','*.shm','*.ddc']
            \}

" 为 Verilog / SystemVerilog 配置 ctags 函数/模块提取规则
let g:Lf_CtagsFuncOpts        = {
            \ 'verilog'       :'--verilog-kinds=cnpr',
            \ 'systemverilog' :'--systemverilog-kinds=cnprCS',
            \ }

" LeaderF 各类资源面板快捷键（菜单/最近打开/函数/全缓冲标签/当前标签/行搜索/窗口）
nnoremap <silent> <leader>fv :WjFiles rtl<CR>
nnoremap <silent> <leader>fh :WjFiles header<CR>
nnoremap <silent> <leader>fs :WjFiles script<CR>
nnoremap <silent> <leader>fd :WjFiles constraint<CR>
nnoremap <silent> <leader>fp :WjFiles report<CR>
nnoremap <silent> <leader>fa :WjFiles all<CR>
noremap <leader>fF :LeaderfSelf<CR>
noremap <leader>fm :LeaderfMru<CR>
noremap <leader>ff :LeaderfFunction<CR>
noremap <leader>fb :LeaderfBufTagAll<CR>
noremap <leader>ft :LeaderfBufTag<CR>
noremap <leader>fl :LeaderfLine<CR>
noremap <leader>fw :LeaderfWindow<CR>

" LeaderF ripgrep 全局文本搜索（交互输入 / 普通模式取光标词 / 可视模式取选中内容）
nmap <leader>fr  <Plug>LeaderfRgPrompt
nmap <leader>fra <Plug>LeaderfRgCwordLiteralNoBoundary
nmap <leader>frb <Plug>LeaderfRgCwordLiteralBoundary
nmap <leader>frc <Plug>LeaderfRgCwordRegexNoBoundary
nmap <leader>frd <Plug>LeaderfRgCwordRegexBoundary

vmap <leader>fra <Plug>LeaderfRgVisualLiteralNoBoundary
vmap <leader>frb <Plug>LeaderfRgVisualLiteralBoundary
vmap <leader>frc <Plug>LeaderfRgVisualRegexNoBoundary
vmap <leader>frd <Plug>LeaderfRgVisualRegexBoundary

" LeaderF Buffer 模糊快速查找切换（替代旧版 bufexplorer）
nnoremap <silent> <leader>b :LeaderfBuffer<CR>

"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
" 代码对齐、滚动、签名回显与 Git 历史
"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
" echodoc.vim：启动时即开启函数参数签名命令行回显
let g:echodoc_enable_at_startup = 1             " 在命令行底部显示当前输入函数的原型参数

" tabular：按指定符号（|、=、\、:、;、'、"、-、空格）快速垂直对齐代码或注释
nnoremap <leader>l       :Tab /\|<CR>
nnoremap <leader>=       :Tab /=<CR>
nnoremap <leader>\       :Tab /\<CR>
nnoremap <leader>:       :Tab /:/l1c0<CR>
nnoremap <leader>;       :Tab /;/l1c0<CR>
nnoremap <leader>'       :Tab /'/l4c0<CR>
nnoremap <leader>"       :Tab /"/l4c0<CR>
nnoremap <leader>_       :Tab /-/l1c0<CR>
nnoremap <leader>''      :Tab /'$/l1c0<CR>
nnoremap <leader><space> :Tab spaces<CR>

vnoremap <leader>l       :Tab /\|<CR>
vnoremap <leader>=       :Tab /=<CR>
vnoremap <leader>\       :Tab /\<CR>
vnoremap <leader>:       :Tab /:/l1c0<CR>
vnoremap <leader>;       :Tab /;/l1c0<CR>
vnoremap <leader>'       :Tab /'/l4c0<CR>
vnoremap <leader>"       :Tab /"/l4c0<CR>
vnoremap <leader>_       :Tab /-/l1c0<CR>
vnoremap <leader>''      :Tab /'$/l1c0<CR>
vnoremap <leader><space> :Tab spaces<CR>

" vim-easy-align：可视/普通模式下按 ga 快速多列对齐（如 Verilog 端口与注释列）
xmap ga <Plug>(EasyAlign)
nmap ga <Plug>(EasyAlign)

" vim-smooth-scroll：平滑半页/整页上下滚动
noremap <silent> <c-u> :call smooth_scroll#up(&scroll, 0, 2)<CR>
noremap <silent> <c-d> :call smooth_scroll#down(&scroll, 0, 2)<CR>
noremap <silent> <c-b> :call smooth_scroll#up(&scroll*2, 0, 4)<CR>
noremap <silent> <c-f> :call smooth_scroll#down(&scroll*2, 0, 4)<CR>

" gv.vim：查看仓库提交历史 / 当前文件历史 / 选中行演变历史
nnoremap <leader>g  :GV<CR>
nnoremap <leader>G  :GV!<CR>
nnoremap <leader>gg :GV?<CR>

" fugitive：Git 状态总览与当前文件 Diff 对比
nnoremap <leader>gs :Git<CR>
nnoremap <leader>gd :Git diff % <CR>

" vim-maximizer：最大化 / 还原当前分屏窗口（使用 ,z 避开 ,m 编译前缀）
nnoremap <silent> <leader>z :MaximizerToggle<CR>

"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
" ALE 异步语法检查配置（替代同步阻塞的 syntastic）
"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
" Verilog / SystemVerilog 默认使用 VCS（,ck 手动检查）和 Verible LSP（规范检查与导航），,Cs 查看状态
let g:ale_linters = {
\   'verilog': ['vcs', 'verible_ls'],
\   'systemverilog': ['vcs', 'verible_ls'],
\ }

let g:ale_enabled = get(g:, 'ale_enabled', 0)                                            " 默认关闭 ALE（写完代码后按 ,ck 开启并检查，重载保留开关状态）
let g:ale_verilog_verilator_options       = '-I/home/wj/IC_Design --lint-only -Wall'     " 默认 Verilator 参数（动态工程由 ftplugin 覆盖）
let g:ale_verilog_verible_ls_executable   = expand('~/.local/bin/verible-verilog-ls')    " Verible LSP 可执行文件路径
let g:ale_verilog_verible_ls_options = '--rules_config_search --lsp_enable_hover --rules=-no-trailing-spaces,-always-comb'
let g:ale_hover_to_floating_preview = 1                                                  " ,jh 在浮窗显示符号类型
let g:ale_sign_error                      = ''                                          " 左侧错误图标
let g:ale_sign_warning                    = ''                                          " 左侧警告图标
let g:airline#extensions#ale#enabled      = 1                                            " 在 Airline 状态栏统计错误/警告数
let g:ale_echo_msg_error_str              = 'E'                                          " 底部报错消息错误前缀
let g:ale_echo_msg_warning_str            = 'W'                                          " 底部报错消息警告前缀
let g:ale_echo_msg_format                 = '[%linter%] %s [%severity%]'                 " 底部诊断信息展示格式
let g:ale_lint_on_text_changed            = 'normal'                                     " 开启 ALE 后仅在普通模式修改文本触发检查
let g:ale_lint_on_insert_leave            = 1                                            " 开启 ALE 后退出插入模式时触发检查
let g:ale_lint_on_enter                   = 1                                            " 开启 ALE 后进入文件缓冲区时触发检查
let g:ale_lint_on_save                    = 1                                            " 开启 ALE 后保存文件时触发检查

" ALE 按需开启检查/切换/关闭、错误跳转与 LSP 导航（,ck 开启并检查 / ,ct 开关切换 / ,cq 关闭清空）
nnoremap <leader>ck :if !get(g:, 'ale_enabled', 0) \| ALEEnable \| else \| ALELint \| endif<CR>
nnoremap <leader>ct :ALEToggle<CR>
nnoremap <leader>cq :ALEDisable<CR>
nnoremap <A-]>      :ALENextWrap<CR>
nnoremap <A-[>      :ALEPreviousWrap<CR>
nnoremap <leader>jd :ALEGoToDefinition<CR>
nnoremap <leader>jr :ALEFindReferences<CR>
nnoremap <leader>jh :ALEHover<CR>

highlight ALEErrorSign   guifg=red              " 设置 ALE 错误标记文字前景色为红色
highlight ALEWarningSign guifg=yellow           " 设置 ALE 警告标记文字前景色为黄色

"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
" 异步运行、代码片段、注释与图标配置
"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
" asyncrun：在外部 GNOME 终端异步运行当前命令
nnoremap sh :AsyncRun -mode=term -pos=gnome 

" UltiSnips 与 YCM/SuperTab 兼容配置
let g:ycm_key_list_select_completion   = ['<C-n>', '<Down>']  " 补全列表向下选择快捷键
let g:ycm_key_list_previous_completion = ['<C-p>', '<Up>']    " 补全列表向上选择快捷键
let g:SuperTabDefaultCompletionType    = '<C-n>'              " SuperTab 默认正向补全方向
let g:UltiSnipsExpandTrigger           = "<tab>"              " 使用 <Tab> 键展开 UltiSnips 代码片段
" let g:UltiSnipsJumpForwardTrigger    = "<tab>"
" let g:UltiSnipsJumpBackwardTrigger   = "<s-tab>"
let g:UltiSnipsEditSplit               = "vertical"           " 编辑代码片段模板时采用垂直分屏

" nerdcommenter 注释插件配置
let g:NERDDefaultAlign = 'left'                 " 块注释时注释符统一在最左侧对齐
let g:NERDSpaceDelims  = 1                      " 注释符与代码之间自动保留一个空格

" vim-devicons 文件图标显示配置
let g:webdevicons_enable                      = 1   " 全局启用 devicons 图标
let g:webdevicons_enable_nerdtree             = 1   " 在 NERDTree 目录树中显示文件图标
let g:webdevicons_enable_airline_tabline      = 1   " 禁用 Airline 顶部 Tabline 图标（保持简洁）
let g:webdevicons_enable_airline_statusline   = 1   " 在 Airline 底部状态栏显示文件类型图标
let g:webdevicons_enable_startify             = 1   " 在 Startify 启动页显示文件图标
let g:WebDevIconsUnicodeDecorateFolderNodes   = 1   " 为文件夹节点启用图标装饰
let g:WebDevIconsUnicodeDecorateFileNodes     = 1   " 为普通文件节点启用图标装饰
let g:WebDevIconsUnicodeGlyphDoubleWidth      = 1   " 使用双倍宽度图标适配等宽字体
let g:webdevicons_conceal_nerdtree_brackets   = 1   " 隐藏 NERDTree 中图标外侧的中括号
let g:WebDevIconsNerdTreeAfterGlyphPadding    = ''  " NERDTree 图标与文件名之间不额外留白
let g:WebDevIconsNerdTreeGitPluginForceVAlign = 1   " 配合 git-plugin 强制对齐目录树图标列
let g:WebDevIconsTabAirLineAfterGlyphPadding  = ' ' " 状态栏图标右侧留白
let g:WebDevIconsTabAirLineBeforeGlyphPadding = ' ' " 状态栏图标左侧留白

" vim-rainbow 彩虹括号配置（需启用插件时生效）
let g:rainbow_active = 1                        " 默认启用彩虹括号配对着色
nnoremap <A-1> :RainbowToggle<CR>

"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
" Automatic-Verilog 与 IC/EDA 辅助配置
"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
let g:atv_snippet_att_en        = 1                          " 自动加载 Verilog 文件头模板
let g:atv_snippet_project       = 'IC_Design'                " 文件头默认工程名称
let g:atv_snippet_company       = ''                         " 文件头默认公司名称
let g:atv_snippet_device        = ''                         " 文件头默认目标器件型号
let g:atv_snippet_author        = 'Bruce Wang'               " 文件头作者署名
let g:atv_snippet_email         = 'wjwyyjr@gmail.com'        " 文件头作者邮箱
let g:atv_snippet_website       = ''                         " 文件头个人主页
let g:atv_autoinst_incl_cmnt    = 0                          " 例化时是否包含注释
let g:atv_autoinst_inst_new     = 0                          " 例化生成时加 new 方式 (0=旧式)
let g:atv_autoinst_inst_del     = 0                          " 例化生成时带删除标记
let g:atv_autoinst_add_dir      = 1                          " 自动例化时附加模块所在路径注释
let g:atv_autoinst_incl_ifdef   = 1                          " 自动例化时保留宏定义条件编译分支
let g:atv_autoinst_95_support   = 1                          " 兼容 Verilog-1995 格式端口提取
let g:atv_autopara_only_port    = 1                          " 仅提取与模块端口相关的参数
let g:atv_autodef_mv            = 1                          " 自动声明变量时支持移动调整位置
let g:atv_crossdir_mode         = 0                          " 跨目录模块检索模式（0:常规 1:filelist 2:tags）
let g:atv_crossdir_flist_browse = 0                          " 是否自动浏览定位 filelist 文件
let g:atv_crossdir_flist_file   = '../filelist/filelist.f'   " 指定默认 filelist.f 路径
let g:atv_rtl_recursive         = 1                          " RtlTree 递归展开全部模块层次结构

" verilog_systemverilog 按需语法折叠（默认保持展开，按 zM 折叠例化/函数/任务/宏，按 za 局部切换）
let g:verilog_syntax_fold_lst   = "instance,function,task,define"

" Automatic-Verilog 自动化快捷键（例化/参数/参数值/reg/wire/声明/RTL树）
nnoremap <leader>ii  :call g:AutoInst(0)<esc>
nnoremap <leader>ip  :call g:AutoPara(0)<esc>
nnoremap <leader>ipv :call g:AutoParaValue(0)<esc>
nnoremap <leader>ir  :call g:AutoReg()<esc>
nnoremap <leader>iw  :call g:AutoWire()<esc>
nnoremap <leader>id  :call g:AutoDef()<esc>
nnoremap <leader>it  :RtlTree<CR>

"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
" Markdown 预览、快捷替换、大文件保护与作者信息
"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
" markdown-preview.nvim 预览控制
let g:mkdp_auto_start         = 1               " 打开 Markdown 文件时自动启动预览服务
let g:mkdp_auto_open          = 0               " 不自动弹窗打开浏览器（按快捷键手动打开）
let g:mkdp_auto_close         = 1               " 关闭 Markdown 缓冲区时自动关闭对应浏览器预览页
let g:mkdp_refresh_slow       = 0               " 实时刷新预览（无需等待保存或光标停止）
let g:mkdp_command_for_global = 0               " 仅在 Markdown 文件中启用预览命令

" Ctrl-M 与回车共用键码，预览仅绑定在 Markdown 缓冲区
augroup WjMarkdownPreview
    autocmd!
    autocmd FileType markdown nnoremap <buffer> <silent> <leader>mv :MarkdownPreviewToggle<CR>
augroup END

" vim-easy-replace 快捷替换触发键
let g:easy_replace_launch_key           = "<leader>r"  " 普通模式下触发替换的快捷键
let g:easy_replace_launch_in_visual_key = "<leader>r"  " 可视模式下触发替换的快捷键

" 使用 wj-vim-settings 的缓冲区局部大文件策略
let g:loaded_LargeFile = 1
let g:ycm_disable_for_files_larger_than_kb = 1024


" AuthorInfo 作者头信息配置
let g:vimrc_author = 'Bruce Wang'               " 默认作者姓名
let g:vimrc_email  = 'wjwyyjr@gmail.com'        " 默认作者邮箱
" let g:vimrc_homepage = 'http://www.vimer.cn'

" 按 F7 自动生成或更新文件头作者信息
nnoremap <F7> :AuthorInfoDetect<cr>

"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
" 个人自定义快捷映射与收尾配置
"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
" 切换当前窗口折行显示 / 切换搜索大小写敏感 / 空格查找当前词并停留首匹配 / Alt-2 切换搜索高亮
nnoremap <leader>ww :setlocal wrap!<CR>
nnoremap <leader>wc :setlocal ic!<CR>
noremap  <space>    *N
nnoremap <A-2>      :setlocal hls!<CR>

" 命令行输入 :h 自动以垂直分屏打开帮助文档
:cabbrev h vert h

" 按 F2 对整个文件执行自动格式化缩进并跳回原光标位置
nnoremap <F2> gg=G<C-o><C-o>

" 可视模式下按 // 直接搜索当前选中的文本片段
vnoremap // y/<c-r>"<cr>

" 按 <leader>ic 插入适配当前语言注释符的 80 字符分割线
nnoremap <leader>ic :call common_func#InsertDivider()<CR>

" 上一行是注释时，回车或 o/O 新建行不再自动续写注释符（置于 plug#end() 之后确保最后执行）
augroup NoAutoComment
    autocmd!
    autocmd FileType,BufEnter * setlocal formatoptions-=c formatoptions-=r formatoptions-=o
augroup END

"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
" vim-which-key 中文分组快捷键提示面板
"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
" 由 wj-vim-settings 统一管理，,s 时同步读取最新菜单
runtime autoload/which_key_config.vim
call which_key_config#Setup()

" 加载用户局部自定义配置（用于覆盖本文件默认设置）
if filereadable(expand($HOME . '/.vimrc.custom.config'))
    source $HOME/.vimrc.custom.config
endif

" 等 indentLine 恢复窗口选项后，再隐藏目录树的图标括号和节点分隔符
function! NERDTreeApplyConceal(winid, timer) abort
    if getwinvar(a:winid, '&filetype') ==# 'nerdtree'
        call win_execute(a:winid, 'setlocal conceallevel=3 concealcursor=nvic')
    endif
endfunction
augroup NERDTreeConceal
    autocmd!
    autocmd FileType,BufWinEnter,WinEnter * if &l:filetype ==# 'nerdtree' |
        \ call timer_start(0, function('NERDTreeApplyConceal', [win_getid()])) |
        \ endif
augroup END
