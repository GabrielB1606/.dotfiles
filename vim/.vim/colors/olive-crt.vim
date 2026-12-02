" olive-crt.vim - Native Vim port of https://github.com/vimcolorschemes/olive-crt.nvim

highlight clear
if exists('syntax_on')
  syntax reset
endif

let g:colors_name = 'olive-crt'

if &background ==# 'light'
  let s:c = {
      \ 'bg':             '#d7d9d3',
      \ 'bg_alt':         '#c9cec3',
      \ 'bg_float':       '#c0c6ba',
      \ 'bg_visual':      '#b6bdae',
      \ 'bg_statusline':  '#c3c9be',
      \ 'border':         '#98a08f',
      \ 'line':           '#808976',
      \ 'fg':             '#282c26',
      \ 'fg_alt':         '#373d35',
      \ 'fg_idle':        '#4d554a',
      \ 'muted':          '#60685b',
      \ 'subtle':         '#9ea68f',
      \ 'selection':      '#a9b0a2',
      \ 'cursor':         '#181b16',
      \ 'olive':          '#4f6718',
      \ 'olive_bright':   '#648221',
      \ 'amber':          '#985300',
      \ 'sand':           '#8a5f00',
      \ 'teal':           '#286257',
      \ 'cyan':           '#116a92',
      \ 'rust':           '#a34c10',
      \ 'red':            '#88413c',
      \ 'violet':         '#72579f',
      \ 'diff_add':       '#ccd7ba',
      \ 'diff_change':    '#d5cfb8',
      \ 'diff_delete':    '#dfc4bc',
      \ 'diff_text':      '#c6b26f',
      \ 'search':         '#a86f07',
      \ 'search_current': '#bc8210',
      \ 'error_bg':       '#e9d0ca',
      \ 'warn_bg':        '#e5dbbb',
      \ 'info_bg':        '#cddfe1',
      \ 'hint_bg':        '#d3e0ce',
      \ }
  let g:terminal_ansi_colors = [
      \ '#282C26', '#88413C', '#4F6718', '#985300',
      \ '#116A92', '#72579F', '#286257', '#D7D9D3',
      \ '#9EA68F', '#88413C', '#648221', '#8A5F00',
      \ '#116A92', '#72579F', '#286257', '#181B16',
      \ ]
else
  set background=dark
  let s:c = {
      \ 'bg':             '#171a15',
      \ 'bg_alt':         '#232720',
      \ 'bg_float':       '#292d26',
      \ 'bg_visual':      '#363c34',
      \ 'bg_statusline':  '#20241d',
      \ 'border':         '#858d80',
      \ 'line':           '#9aa393',
      \ 'fg':             '#fbfcf6',
      \ 'fg_alt':         '#edf0e6',
      \ 'fg_idle':        '#d8dece',
      \ 'muted':          '#c0c7b7',
      \ 'subtle':         '#99a293',
      \ 'selection':      '#616b5c',
      \ 'cursor':         '#fbfcf7',
      \ 'olive':          '#bccd80',
      \ 'olive_bright':   '#ecf6ae',
      \ 'amber':          '#f7c775',
      \ 'sand':           '#fbe09f',
      \ 'teal':           '#a5d6cb',
      \ 'cyan':           '#90dde4',
      \ 'rust':           '#f5a764',
      \ 'red':            '#ea938b',
      \ 'violet':         '#dac3ed',
      \ 'diff_add':       '#2d4227',
      \ 'diff_change':    '#564d30',
      \ 'diff_delete':    '#653633',
      \ 'diff_text':      '#98854b',
      \ 'search':         '#bd9d46',
      \ 'search_current': '#ffd36c',
      \ 'error_bg':       '#613330',
      \ 'warn_bg':        '#61492f',
      \ 'info_bg':        '#284d4b',
      \ 'hint_bg':        '#345033',
      \ }
  let g:terminal_ansi_colors = [
      \ '#1D211A', '#EA938B', '#BCCD80', '#F7C775',
      \ '#90DDE4', '#DAC3ED', '#A5D6CB', '#FBFCF6',
      \ '#99A293', '#EA938B', '#ECF6AE', '#FBE09F',
      \ '#90DDE4', '#DAC3ED', '#A5D6CB', '#FBFCF7',
      \ ]
endif

function! s:hi(group, fg, bg, attr, sp) abort
  let l:cmd = 'highlight ' . a:group
  let l:cmd .= ' guifg=' . (empty(a:fg) ? 'NONE' : a:fg)
  let l:cmd .= ' guibg=' . (empty(a:bg) ? 'NONE' : a:bg)
  let l:cmd .= ' gui=' . (empty(a:attr) ? 'NONE' : a:attr)
  let l:cmd .= ' cterm=' . (empty(a:attr) ? 'NONE' : a:attr)
  if !empty(a:sp)
    let l:cmd .= ' guisp=' . a:sp
  endif
  execute l:cmd
endfunction

" --- Editor Highlight Groups ---
call s:hi('Normal',         s:c.fg,           s:c.bg,             '',          '')
call s:hi('NormalNC',       s:c.fg,           s:c.bg,             '',          '')
call s:hi('NormalFloat',    s:c.fg,           s:c.bg_float,       '',          '')
call s:hi('FloatBorder',    s:c.border,       s:c.bg_float,       '',          '')
call s:hi('ColorColumn',    '',               s:c.bg_alt,         '',          '')
call s:hi('Conceal',        s:c.subtle,       '',                 '',          '')
call s:hi('Cursor',         s:c.bg,           s:c.cursor,         '',          '')
call s:hi('lCursor',        s:c.bg,           s:c.cursor,         '',          '')
call s:hi('CursorIM',       s:c.bg,           s:c.cursor,         '',          '')
call s:hi('CursorColumn',   '',               s:c.bg_alt,         '',          '')
call s:hi('CursorLine',     '',               s:c.bg_alt,         '',          '')
call s:hi('CursorLineNr',   s:c.fg,           '',                 'bold',      '')
call s:hi('LineNr',         s:c.subtle,       '',                 '',          '')
call s:hi('Directory',      s:c.teal,         '',                 'bold',      '')
call s:hi('EndOfBuffer',    s:c.bg,           '',                 '',          '')
call s:hi('ErrorMsg',       s:c.red,          '',                 'bold',      '')
call s:hi('WarningMsg',     s:c.amber,        '',                 'bold',      '')
call s:hi('MoreMsg',        s:c.olive,        '',                 'bold',      '')
call s:hi('ModeMsg',        s:c.olive_bright, '',                 'bold',      '')
call s:hi('Folded',         s:c.muted,        s:c.bg_alt,         '',          '')
call s:hi('FoldColumn',     s:c.subtle,       '',                 '',          '')
call s:hi('SignColumn',     s:c.subtle,       s:c.bg,             '',          '')
call s:hi('IncSearch',      s:c.bg,           s:c.search_current, 'bold',      '')
call s:hi('CurSearch',      s:c.bg,           s:c.search_current, 'bold',      '')
call s:hi('Search',         s:c.bg,           s:c.search,         'bold',      '')
call s:hi('MatchParen',     s:c.fg,           s:c.selection,      'bold',      '')
call s:hi('NonText',        s:c.subtle,       '',                 '',          '')
call s:hi('Pmenu',          s:c.fg,           s:c.bg_float,       '',          '')
call s:hi('PmenuSel',       s:c.bg,           s:c.olive_bright,   'bold',      '')
call s:hi('PmenuSbar',      '',               s:c.bg_alt,         '',          '')
call s:hi('PmenuThumb',     '',               s:c.border,         '',          '')
call s:hi('Question',       s:c.teal,         '',                 'bold',      '')
call s:hi('QuickFixLine',   '',               s:c.selection,      'bold',      '')
call s:hi('SpecialKey',     s:c.subtle,       '',                 '',          '')
call s:hi('SpellBad',       '',               '',                 'undercurl', s:c.red)
call s:hi('SpellCap',       '',               '',                 'undercurl', s:c.amber)
call s:hi('SpellLocal',     '',               '',                 'undercurl', s:c.teal)
call s:hi('SpellRare',      '',               '',                 'undercurl', s:c.violet)
call s:hi('StatusLine',     s:c.fg,           s:c.bg_statusline,  '',          '')
call s:hi('StatusLineNC',   s:c.muted,        s:c.bg_alt,         '',          '')
call s:hi('StatusLineTerm', s:c.fg,           s:c.bg_statusline,  '',          '')
call s:hi('StatusLineTermNC', s:c.muted,      s:c.bg_alt,         '',          '')
call s:hi('Substitute',     s:c.bg,           s:c.amber,          'bold',      '')
call s:hi('TabLine',        s:c.muted,        s:c.bg_alt,         '',          '')
call s:hi('TabLineFill',    '',               s:c.bg_alt,         '',          '')
call s:hi('TabLineSel',     s:c.fg,           s:c.bg_statusline,  'bold',      '')
call s:hi('Title',          s:c.olive,        '',                 'bold',      '')
call s:hi('Visual',         '',               s:c.bg_visual,      '',          '')
call s:hi('VisualNOS',      '',               s:c.selection,      '',          '')
call s:hi('Whitespace',     s:c.subtle,       '',                 '',          '')
call s:hi('WildMenu',       s:c.bg,           s:c.teal,           'bold',      '')
call s:hi('VertSplit',      s:c.border,       s:c.bg,             '',          '')
call s:hi('WinSeparator',   s:c.border,       s:c.bg,             '',          '')

" --- Syntax Highlight Groups ---
call s:hi('Comment',        s:c.muted,        '',                 '',          '')
call s:hi('Constant',       s:c.sand,         '',                 '',          '')
call s:hi('String',         s:c.cyan,         '',                 '',          '')
call s:hi('Character',      s:c.cyan,         '',                 '',          '')
call s:hi('Number',         s:c.sand,         '',                 '',          '')
call s:hi('Boolean',        s:c.violet,       '',                 '',          '')
call s:hi('Float',          s:c.sand,         '',                 '',          '')
call s:hi('Identifier',     s:c.fg_alt,       '',                 '',          '')
call s:hi('Function',       s:c.rust,         '',                 '',          '')
call s:hi('Statement',      s:c.olive,        '',                 '',          '')
call s:hi('Conditional',    s:c.olive,        '',                 '',          '')
call s:hi('Repeat',         s:c.olive,        '',                 '',          '')
call s:hi('Label',          s:c.olive,        '',                 '',          '')
call s:hi('Operator',       s:c.fg_alt,       '',                 '',          '')
call s:hi('Keyword',        s:c.olive,        '',                 'bold',      '')
call s:hi('Exception',      s:c.rust,         '',                 '',          '')
call s:hi('PreProc',        s:c.rust,         '',                 '',          '')
call s:hi('Include',        s:c.rust,         '',                 '',          '')
call s:hi('Define',         s:c.rust,         '',                 '',          '')
call s:hi('Macro',          s:c.rust,         '',                 '',          '')
call s:hi('PreCondit',      s:c.rust,         '',                 '',          '')
call s:hi('Type',           s:c.cyan,         '',                 '',          '')
call s:hi('StorageClass',   s:c.cyan,         '',                 '',          '')
call s:hi('Structure',      s:c.cyan,         '',                 '',          '')
call s:hi('Typedef',        s:c.cyan,         '',                 '',          '')
call s:hi('Special',        s:c.rust,         '',                 '',          '')
call s:hi('SpecialChar',    s:c.cyan,         '',                 '',          '')
call s:hi('Tag',            s:c.teal,         '',                 '',          '')
call s:hi('Delimiter',      s:c.subtle,       '',                 '',          '')
call s:hi('Debug',          s:c.red,          '',                 '',          '')
call s:hi('Underlined',     s:c.cyan,         '',                 'underline', '')
call s:hi('Ignore',         s:c.subtle,       '',                 '',          '')
call s:hi('Error',          s:c.red,          s:c.error_bg,       'bold',      '')
call s:hi('Todo',           s:c.bg,           s:c.search_current, 'bold',      '')
call s:hi('Added',          s:c.olive_bright, '',                 '',          '')
call s:hi('Changed',        s:c.amber,        '',                 '',          '')
call s:hi('Removed',        s:c.red,          '',                 '',          '')
call s:hi('DiffAdd',        s:c.olive_bright, s:c.diff_add,       '',          '')
call s:hi('DiffChange',     s:c.amber,        s:c.diff_change,    '',          '')
call s:hi('DiffDelete',     s:c.red,          s:c.diff_delete,    '',          '')
call s:hi('DiffText',       s:c.fg,           s:c.diff_text,      'bold',      '')

" --- LSP & Diagnostics (yegappan/lsp) ---
call s:hi('LspDiagInlineError',        '',               '',           'undercurl', s:c.red)
call s:hi('LspDiagInlineWarning',      '',               '',           'undercurl', s:c.amber)
call s:hi('LspDiagInlineInfo',         '',               '',           'undercurl', s:c.cyan)
call s:hi('LspDiagInlineHint',         '',               '',           'undercurl', s:c.olive_bright)
call s:hi('LspDiagSignErrorText',      s:c.red,          s:c.bg,       'bold',      '')
call s:hi('LspDiagSignWarningText',    s:c.amber,        s:c.bg,       'bold',      '')
call s:hi('LspDiagSignInfoText',       s:c.cyan,         s:c.bg,       '',          '')
call s:hi('LspDiagSignHintText',       s:c.olive_bright, s:c.bg,       '',          '')
call s:hi('LspDiagVirtualTextError',   s:c.red,          s:c.error_bg, '',          '')
call s:hi('LspDiagVirtualTextWarning', s:c.amber,        s:c.warn_bg,  '',          '')
call s:hi('LspDiagVirtualTextInfo',    s:c.cyan,         s:c.info_bg,  '',          '')
call s:hi('LspDiagVirtualTextHint',    s:c.olive_bright, s:c.hint_bg,  '',          '')
call s:hi('LspSigActiveParameter',     s:c.bg,           s:c.search_current, 'bold', '')

unlet s:c
delfunction s:hi
