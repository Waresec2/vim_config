" plugins.vim  —  plugins, and the settings/keys that belong to them
"
" vim-plug (the plugin manager) and every plugin listed below install
" themselves the first time Vim starts on a new machine. They're stored in
" ~/.local/share/vim, so this folder only ever holds your own files.
"
" Add a plugin:  add a Plug line, then restart Vim
" Update all:    :PlugUpdate

let s:data = expand('~/.local/share/vim')

" --- Get vim-plug -------------------------------------------------------
if !filereadable(s:data . '/autoload/plug.vim')
  silent execute '!curl -fsLo ' . s:data . '/autoload/plug.vim --create-dirs'
        \ 'https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim'
endif
if !filereadable(s:data . '/autoload/plug.vim')
  finish        " download failed (offline?): skip plugins, the rest still works
endif
execute 'set runtimepath+=' . s:data

" --- Plugin list --------------------------------------------------------
call plug#begin(s:data . '/plugged')
Plug 'preservim/nerdtree'               " file tree sidebar
Plug 'itchyny/lightline.vim'
call plug#end()

" --- NERDTree -----------------------------------------------------------
nnoremap <leader>e :NERDTreeToggle<CR>
nnoremap <leader>f :NERDTreeFind<CR>

let NERDTreeShowHidden = 1              " show dotfiles (.bashrc, .config...)
let NERDTreeMinimalUI  = 1              " hide the help banner at the top

" Vim waits up to 1s after a key if a longer shortcut starts with it.
" NERDTree has C + CD and F + FL, which made C and F slow. Moving the
" rarely used long ones onto g makes C and F instant.
let NERDTreeMapCWD             = 'gC'   " was CD: tree root = Vim's cwd
let NERDTreeMapToggleFileLines = 'gF'   " was FL: show line counts
" NERDTree uses Ctrl-j/k inside the tree, which would override the
" window-moving keys from keymaps.vim. Give them back.
let NERDTreeMapJumpNextSibling = 'gj'
let NERDTreeMapJumpPrevSibling = 'gk'

" LightLine config
set laststatus=2        " always show the status line
set noshowmode          " lightline shows the mode, so hide Vim's own -- INSERT --
let g:lightline = { 'colorscheme': 'racehud' }

" --- Automatic actions --------------------------------------------------
" (The augroup stops Space r from adding these again on every reload.)
augroup my_plugins
  autocmd!
  " On startup, install any plugin in the list that isn't installed yet.
  autocmd VimEnter * if !empty(filter(copy(g:plugs), '!isdirectory(v:val.dir)'))
        \ | PlugInstall --sync | source $MYVIMRC | endif
  " Close Vim when the file tree is the only window left.
  autocmd BufEnter * if winnr('$') == 1 && &filetype ==# 'nerdtree'
        \ | call feedkeys(":quit\<CR>:\<BS>") | endif
augroup END
