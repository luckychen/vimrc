set number
syntax on
set tabstop=4
set shiftwidth=4
set tags=./.tags/,.tags;
set tags+=~/.cache/tags;
packadd termdebug
let g:termdebug_wide = 1 
"let g:termdebugger = '/usr/local/cuda-9.2/bin/cuda-gdb'
"let g:termdebugger = '/home/cchen/pkgs/Downloads/gdb-7.12.1/build/bin/gdb'
map <F4> :Termdebug<cr>
filetype plugin on
set omnifunc=syntaxcomplete#Complete
call plug#begin('~/.vim/plugged')

Plug 'skywind3000/asyncrun.vim'
Plug 'fatih/vim-go'
Plug 'ludovicchabant/vim-gutentags'
Plug 'ervandew/supertab'

call plug#end()
"open quickfix window, height6
let g:asyncrun_open = 12  

" gutentags serch for project root directory，stop search when tach this
" directory/file names"
let g:gutentags_project_root = ['.root', '.svn', '.git', '.project']
"let g:gutentags_ctags_executable = '/home/cchen/pkgs/installed_pkgs/ctags/bin/ctags'

" the extension of that data files"
let g:gutentags_ctags_tagfile = '.tags'

" put the tags file to ~/.cache/tags instead of project directory"
let s:vim_tags = expand('~/.cache/tags')
let g:gutentags_cache_dir = s:vim_tags
" create ~/.cache/tags if not exist"
if !isdirectory(s:vim_tags)
   silent! call mkdir(s:vim_tags, 'p')
endif
let g:gutentags_ctags_extra_args = ['--langmap=c++:+.cu']
let g:SuperTabClosePreviewOnPopupClose = 1 
let g:SuperTabDefaultCompletionTypeDiscovery = [ 
\ "&completefunc:<c-x><c-u>",
\ "&omnifunc:<c-x><c-o>",
\ ]
let g:SuperTabLongestHighlight = 1 
"the shortcut
nnoremap <F10> :call asyncrun#quickfix_toggle(12)<cr>
nnoremap <F5> :AsyncRun make<cr>
nnoremap <F6> :AsyncRun make run<cr>
nnoremap ^Y :"*y

