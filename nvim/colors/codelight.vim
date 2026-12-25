" Code Light
" A minimal light colorscheme inspired by Alabaster and VS Code Light+.
" Uses terminal default background and foreground, with only a few colors.

scriptencoding utf-8

set background=light
hi clear
if exists("syntax_on")
    syntax reset
endif
let g:colors_name = "codelight"

if &t_Co >= 256
    let s:term256 = 1
elseif !exists("s:term256")
    let s:term256 = 0
endif

fun! <sid>hi(group, fg, bg, attr, sp)
    if !empty(a:fg)
        exec "hi " . a:group . " guifg=" . a:fg.gui . " ctermfg=" . (s:term256 ? a:fg.cterm256 : a:fg.cterm)
    endif
    if !empty(a:bg)
        exec "hi " . a:group . " guibg=" . a:bg.gui . " ctermbg=" . (s:term256 ? a:bg.cterm256 : a:bg.cterm)
    endif
    if a:attr != ""
        exec "hi " . a:group . " gui=" . a:attr . " cterm=" . a:attr
    endif
    if !empty(a:sp)
        exec "hi " . a:group . " guisp=" . a:sp.gui
    endif
endfun

" -----------
" Palette:
" -----------

let s:none  = {'gui': 'NONE', 'cterm': 'NONE', 'cterm256': 'NONE'}
let s:front = s:none
let s:back  = s:none

" UI surfaces (tuned for #f7f7f7 terminal background)
let s:subtle      = {'gui': '#efefef', 'cterm': 'NONE', 'cterm256': '255'}
let s:surface     = {'gui': '#e6e6e6', 'cterm': '07',   'cterm256': '254'}
let s:surface_hi  = {'gui': '#dcdcdc', 'cterm': '07',   'cterm256': '253'}
let s:border      = {'gui': '#d0d0d0', 'cterm': '07',   'cterm256': '252'}
let s:muted       = {'gui': '#777777', 'cterm': '08',   'cterm256': '243'}
let s:selection   = {'gui': '#bfdbfe', 'cterm': '12',   'cterm256': '153'}

" Syntax (Alabaster / VS Code Light+ inspired)
let s:blue      = {'gui': '#325cc0', 'cterm': '04', 'cterm256': '25'}
let s:green     = {'gui': '#448c27', 'cterm': '02', 'cterm256': '28'}
let s:sea_green = {'gui': '#098658', 'cterm': '02', 'cterm256': '29'}
let s:red       = {'gui': '#aa3731', 'cterm': '01', 'cterm256': '124'}
let s:amber     = {'gui': '#cb9000', 'cterm': '03', 'cterm256': '172'}
let s:ochre     = {'gui': '#795e26', 'cterm': '03', 'cterm256': '94'}
let s:teal      = {'gui': '#0083b2', 'cterm': '06', 'cterm256': '31'}

" Search & Diff
let s:search      = {'gui': '#fde68a', 'cterm': '11', 'cterm256': '222'}
let s:search_cur  = {'gui': '#f2af50', 'cterm': '03', 'cterm256': '215'}
let s:diff_add    = {'gui': '#e6f4ea', 'cterm': '10', 'cterm256': '194'}
let s:diff_change = {'gui': '#e8f0fe', 'cterm': '12', 'cterm256': '189'}
let s:diff_delete = {'gui': '#fce8e6', 'cterm': '09', 'cterm256': '224'}
let s:diff_text   = {'gui': '#bfdbfe', 'cterm': '12', 'cterm256': '153'}

" -------
" UI:
" -------

call <sid>hi('Normal',       s:front,     s:back,       'none', {})
call <sid>hi('ColorColumn',  {},          s:subtle,     'none', {})
call <sid>hi('Cursor',       s:back,      s:front,      'none', {})
call <sid>hi('CursorLine',   {},          s:none,       'none', {})
hi! link CursorColumn CursorLine
call <sid>hi('Directory',    s:blue,      s:none,       'none', {})
call <sid>hi('DiffAdd',      s:front,     s:diff_add,   'none', {})
call <sid>hi('DiffChange',   s:front,     s:diff_change,'none', {})
call <sid>hi('DiffDelete',   s:front,     s:diff_delete,'none', {})
call <sid>hi('DiffText',     s:front,     s:diff_text,  'none', {})
call <sid>hi('EndOfBuffer',  s:muted,     s:back,       'none', {})
call <sid>hi('ErrorMsg',     s:red,       s:back,       'none', {})
call <sid>hi('VertSplit',    s:border,    s:back,       'none', {})
hi! link WinSeparator VertSplit
call <sid>hi('Folded',       s:muted,     s:subtle,     'none', {})
call <sid>hi('FoldColumn',   s:muted,     s:back,       'none', {})
call <sid>hi('SignColumn',   {},          s:back,       'none', {})
call <sid>hi('IncSearch',    s:front,     s:search_cur, 'none', {})
call <sid>hi('LineNr',       s:muted,     s:back,       'none', {})
call <sid>hi('CursorLineNr', s:front,     s:back,       'none', {})
call <sid>hi('MatchParen',   s:none,      s:selection,  'none', {})
call <sid>hi('ModeMsg',      s:front,     s:none,       'none', {})
hi! link MoreMsg ModeMsg
call <sid>hi('NonText',      s:muted,     s:none,       'none', {})
call <sid>hi('Pmenu',        s:front,     s:surface,    'none', {})
call <sid>hi('PmenuSel',     s:front,     s:selection,  'none', {})
call <sid>hi('PmenuSbar',    {},          s:surface_hi, 'none', {})
call <sid>hi('PmenuThumb',   {},          s:muted,      'none', {})
call <sid>hi('Question',     s:blue,      s:back,       'none', {})
call <sid>hi('Search',       s:front,     s:search,     'none', {})
call <sid>hi('SpecialKey',   s:muted,     s:none,       'none', {})
call <sid>hi('StatusLine',   s:front,     s:surface_hi, 'none', {})
call <sid>hi('StatusLineNC', s:muted,     s:subtle,     'none', {})
call <sid>hi('TabLine',      s:muted,     s:surface,    'none', {})
call <sid>hi('TabLineFill',  s:muted,     s:surface,    'none', {})
call <sid>hi('TabLineSel',   s:front,     s:surface_hi, 'none', {})
call <sid>hi('Title',        s:blue,      s:none,       'none', {})
call <sid>hi('Visual',       s:front,     s:selection,  'none', {})
hi! link VisualNOS Visual
call <sid>hi('WarningMsg',   s:amber,     s:back,       'none', {})
call <sid>hi('WildMenu',     s:front,     s:selection,  'none', {})
hi! link NormalFloat Pmenu
hi! link FloatBorder Pmenu

" Legacy diff
hi! link diffAdded DiffAdd
hi! link diffChanged DiffChange
hi! link diffRemoved DiffDelete

" ----------------
" Syntax:
" ----------------

call <sid>hi('Comment',        s:green, {}, 'none', {})
call <sid>hi('Constant',       s:front, {}, 'none', {})
call <sid>hi('String',         s:red,   {}, 'none', {})
call <sid>hi('Character',      s:red,   {}, 'none', {})
call <sid>hi('Number',         s:sea_green, {}, 'none', {})
call <sid>hi('Boolean',        s:blue,      {}, 'none', {})
hi! link Float Number
call <sid>hi('Identifier',     s:front,     {}, 'none', {})
call <sid>hi('Function',       s:ochre,     {}, 'none', {})
call <sid>hi('Statement',      s:blue,  {}, 'none', {})
call <sid>hi('Conditional',    s:blue,  {}, 'none', {})
call <sid>hi('Repeat',         s:blue,  {}, 'none', {})
call <sid>hi('Label',          s:blue,  {}, 'none', {})
call <sid>hi('Operator',       s:front, {}, 'none', {})
call <sid>hi('Keyword',        s:blue,  {}, 'none', {})
call <sid>hi('Exception',      s:blue,  {}, 'none', {})
call <sid>hi('PreProc',        s:blue,  {}, 'none', {})
call <sid>hi('Include',        s:blue,  {}, 'none', {})
call <sid>hi('Define',         s:blue,  {}, 'none', {})
call <sid>hi('Macro',          s:blue,  {}, 'none', {})
call <sid>hi('PreCondit',      s:blue,  {}, 'none', {})
call <sid>hi('Type',           s:teal,  {}, 'none', {})
call <sid>hi('StorageClass',   s:teal,  {}, 'none', {})
call <sid>hi('Structure',      s:teal,  {}, 'none', {})
call <sid>hi('Typedef',        s:teal,  {}, 'none', {})
call <sid>hi('Special',        s:front, {}, 'none', {})
call <sid>hi('SpecialChar',    s:front, {}, 'none', {})
call <sid>hi('Tag',            s:blue,  {}, 'none', {})
call <sid>hi('Delimiter',      s:front, {}, 'none', {})
call <sid>hi('SpecialComment', s:green, {}, 'none', {})
call <sid>hi('Debug',          s:front, {}, 'none', {})
call <sid>hi('Underlined',     s:none,  {}, 'underline', {})
call <sid>hi('Conceal',        s:front, s:back, 'none', {})
call <sid>hi('Ignore',         s:back,  {}, 'none', {})
call <sid>hi('Error',          s:red,   s:back, 'undercurl', s:red)
call <sid>hi('Todo',           s:front, s:search, 'none', {})
call <sid>hi('SpellBad',       s:red,   s:back, 'undercurl', s:red)
call <sid>hi('SpellCap',       s:red,   s:back, 'undercurl', s:red)
call <sid>hi('SpellRare',      s:red,   s:back, 'undercurl', s:red)
call <sid>hi('SpellLocal',     s:red,   s:back, 'undercurl', s:red)

" ----------------
" Diagnostics & Treesitter (Neovim):
" ----------------

if has("nvim")
    call <sid>hi('DiagnosticError', s:red,   {}, 'none', {})
    call <sid>hi('DiagnosticWarn',  s:amber, {}, 'none', {})
    call <sid>hi('DiagnosticInfo',  s:blue,  {}, 'none', {})
    call <sid>hi('DiagnosticHint',  s:teal,  {}, 'none', {})
    call <sid>hi('DiagnosticUnderlineError', {}, {}, 'underline', s:red)
    call <sid>hi('DiagnosticUnderlineWarn',  {}, {}, 'underline', s:amber)
    call <sid>hi('DiagnosticUnderlineInfo',  {}, {}, 'underline', s:blue)
    call <sid>hi('DiagnosticUnderlineHint',  {}, {}, 'underline', s:teal)

    hi! link @variable Normal
    hi! link @variable.builtin Normal
    hi! link @variable.parameter Normal
    hi! link @variable.member Normal
    hi! link @constant Constant
    hi! link @constant.builtin Constant
    hi! link @constant.macro Constant
    hi! link @property Normal
    hi! link @field Normal
    hi! link @parameter Normal

    hi! link @function Function
    hi! link @function.builtin Function
    hi! link @function.call Function
    hi! link @function.macro Function
    hi! link @method Function
    hi! link @method.call Function
    hi! link @constructor Function

    hi! link @keyword Keyword
    hi! link @keyword.coroutine Keyword
    hi! link @keyword.function Keyword
    hi! link @keyword.operator Keyword
    hi! link @keyword.import Include
    hi! link @keyword.type Type
    hi! link @keyword.modifier Keyword
    hi! link @keyword.repeat Repeat
    hi! link @keyword.return Keyword
    hi! link @keyword.debug Keyword
    hi! link @keyword.exception Exception
    hi! link @keyword.conditional Conditional
    hi! link @keyword.directive Include
    hi! link @conditional Conditional
    hi! link @repeat Repeat
    hi! link @exception Exception
    hi! link @include Include
    hi! link @label Label

    hi! link @type Type
    hi! link @type.builtin Type
    hi! link @type.definition Type
    hi! link @type.qualifier Type
    hi! link @attribute Normal
    hi! link @namespace Normal

    hi! link @string String
    hi! link @string.escape Special
    hi! link @string.regex String
    hi! link @string.special Special
    hi! link @character Character
    hi! link @number Number
    hi! link @boolean Boolean
    hi! link @float Float

    hi! link @punctuation.bracket Normal
    hi! link @punctuation.delimiter Normal
    hi! link @punctuation.special Normal
    hi! link @operator Operator

    hi! link @comment Comment
    hi! link @comment.documentation Comment

    hi! link @markup.heading Title
    hi! link @markup.strong Normal
    hi! link @markup.italic Normal
    hi! link @markup.underline Underlined
    hi! link @markup.raw String
    hi! link @markup.link Underlined

    hi! link @tag Keyword
    hi! link @tag.attribute Normal
    hi! link @tag.delimiter Normal
endif
