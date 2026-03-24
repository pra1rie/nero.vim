" ==============================================================================
" Vim syntax file
" Language:        Nero
" Original Author: Rumi <https://github.com/pra1rie>
" URL:            https://github.com/pra1rie/nero.vim
" Last Change:     March 24, 2026
"
" Rumi's toy little language (https://github.com/pra1rie/nerolang) syntax for (neo)vim.
" ==============================================================================

if v:version < 600
  syntax clear
elseif exists('b:current_syntax')
  finish
endif

syn region  neroComment  start=+#+ end=+$+ contains=neroTodo,@Spell
syn keyword neroTodo     TODO NOTE FIXME BUG XXX contained

syn keyword neroKeyword  break def elif else if for import
syn keyword neroKeyword  next return while

syn keyword neroBuiltin  echo read exit keys push pop len chr ord
syn keyword neroBuiltin  dup typeof string number system arguments
syn keyword neroBuiltin  range \contains split write_file read_file

syn match   neroVariable '\<\h\w*\>'
syn match   neroFunction '\<\h\w*\>\s*\ze('

if get(g:, 'nero_highlight_operators', 0)
    syn match neroOperator '[\=\!\+\-\*\/\%\&\|\<\>\~\^]'
endif

if get(g:, 'nero_highlight_separators', 0)
    syn match neroOperator '[{}()\[\]\,\.]'
endif

syn keyword neroBoolean  true false nil
syn match   neroNumber   '\d\+\(\.\d\+\)\?'
syn match   neroNumber   '0[xX]\x\+'

syn region neroString start=+"+ end=+"+ contains=neroEscape,@Spell
syn region neroString start=+'+ end=+'+ contains=neroEscape,@Spell
syn match  neroEscape +\\[nrtes'"\\]+ contained

hi def link neroKeyword   Keyword
hi def link neroBuiltin   Macro
hi def link neroVariable  Variable
hi def link neroFunction  Function
hi def link neroNumber    Number
hi def link neroString    String
hi def link neroBoolean   Boolean
hi def link neroEscape    Special
hi def link neroOperator  Operator
hi def link neroComment   Comment
hi def link neroTodo      Todo

let b:current_syntax = 'nero'
