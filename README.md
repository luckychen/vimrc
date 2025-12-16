# My Vim Configuration

This repository contains my personal Vim configuration file (`.vimrc`) along with the necessary setup files.

## Features

- Line numbers display
- Syntax highlighting
- Tab configuration (4 spaces)
- Ctags integration for code navigation
- Built-in debugger support (Termdebug)
- Plugin management with vim-plug

## Installed Plugins

### Plugin Manager
- **vim-plug** - Modern Vim plugin manager

### Plugins
1. **asyncrun.vim** - Run shell commands asynchronously
   - `F5`: Run `make`
   - `F6`: Run `make run`
   - `F10`: Toggle quickfix window

2. **vim-go** - Go language support
   - Provides autocompletion, syntax highlighting, and Go-specific tools

3. **vim-gutentags** - Automatic tag generation
   - Generates tags in `~/.cache/tags`
   - Supports C++/CUDA files (`.cu` extension)

4. **supertab** - Enhanced tab completion
   - Uses omnifunc for intelligent completion

## Installation

### 1. Clone the repository
```bash
git clone git@github.com:luckychen/vimrc.git ~/.vim
```

### 2. Create symlink to .vimrc
```bash
ln -s ~/.vim/.vimrc ~/.vimrc
```

### 3. Ensure vim-plug is installed
```bash
# The plug.vim file is already included in ~/.vim/autoload/plug.vim
# If you need to reinstall it manually:
curl -fLo ~/.vim/autoload/plug.vim --create-dirs \
    https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim
```

### 4. Install plugins
```bash
# Open Vim and run:
vim
:PlugInstall
```

## Key Mappings

- `F4`: Start Termdebug (Vim's built-in debugger)
- `F5`: Run `make` (async)
- `F6`: Run `make run` (async)
- `F10`: Toggle quickfix window
- `Ctrl+Y`: Copy to system clipboard

## Directory Structure

```
~/.vim/
├── .vimrc          # Main configuration file
├── autoload/
│   └── plug.vim    # vim-plug plugin manager
└── plugged/        # Plugins will be installed here (after running :PlugInstall)
```

## Tag Generation

The configuration is set up to use `gutentags` for automatic tag generation:
- Tags are stored in `~/.cache/tags`
- Project root is detected by presence of `.git`, `.svn`, `.root`, or `.project`
- Supports C++ CUDA files with `.cu` extension

## Debugging Configuration

Uses Vim's built-in `Termdebug` plugin:
- Default debugger: system `gdb`
- Custom debugger paths are commented out (can be uncommented as needed)

## Notes

- The configuration assumes you have `ctags` installed
- For Go development, ensure you have Go installed
- The quickfix window opens with height 12 when running async commands