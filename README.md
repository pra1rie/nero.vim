# Nero.vim

Syntax highlighting for my [toy language nero](https://github.com/pra1rie/nerolang).

## Preview

![using my custom colorscheme](./preview.png)
Editing the example compiler for my vm (https://github.com/pra1rie/zoevm)

## Installation

With [vim-plug](https://github.com/junegunn/vim-plug):
```
Plug 'pra1rie/nero.vim'
```

### Manual installation

* Copy files to your `~/.vim` directory.

## Configuration

Enable highlighting operators:
```
let g:nero_highlight_operators=1
```

Enable highlight brackets and commas as operators:
```
let g:nero_highlight_separators=1
```

