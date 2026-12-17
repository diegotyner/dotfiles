Experimenting with a switch to zsh. Initially like the completions and the syntax highlighting, but losing some keybind familiarity coming from bash.

Setup:
`sudo apt install zsh zsh-autosuggestions zsh-syntax-highlighting`
`cd /path/to/dotfile && stow -t ~ zsh`
`chsh -s $(which zsh)`
