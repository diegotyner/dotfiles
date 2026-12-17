# History (HISTCONTROL=ignoreboth, histappend, HISTSIZE/HISTFILESIZE)
HISTFILE=~/.zsh_history
HISTSIZE=1000
SAVEHIST=2000
setopt append_history hist_ignore_dups hist_ignore_space
setopt interactive_comments


# Keep bash-style keys (zsh switches to vi keys because EDITOR=nvim)
bindkey -e
bindkey '^[[1;5D' backward-word        # Ctrl+←
bindkey '^[[1;5C' forward-word         # Ctrl+→

# Completion (replaces the bash_completion block)
autoload -Uz compinit && compinit

# lesspipe
[ -x /usr/bin/lesspipe ] && eval "$(SHELL=/bin/sh lesspipe)"


# ls/grep colors
if [ -x /usr/bin/dircolors ]; then
	test -r ~/.dircolors && eval "$(dircolors -b ~/.dircolors)" || eval "$(dircolors -b)"
	alias ls='ls --color=auto'
	alias grep='grep --color=auto'
	alias fgrep='fgrep --color=auto'
	alias egrep='egrep --color=auto'
fi

alias ll='ls -alFh'
alias la='ls -A'

alias l='ls -CF'
alias alert='notify-send --urgency=low -i "$([ $? = 0 ] && echo terminal || echo error)" "$(history|tail -n1|sed -e '\''s/^\s*[0-9]\+\s*//;s/[;&|]\s*alert$//'\'')"'

if [ -f ~/.bash_aliases ]; then
	. ~/.bash_aliases
fi

export NVM_DIR="$HOME/.nvm"

[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"

# My additions
. "$HOME/.cargo/env"

alias syncvault="~/sh-utils/sync_and_push.sh"
alias rn-dl="~/sh-utils/download-renamer.sh"
stty -ixon # Makes C-s not freeze terminal, NEEDED for tmux leader remap

alias devenv="~/sh-utils/tmux_setup.sh"
alias tmux-session="~/sh-utils/tmux-session.sh"
alias git-quickpush="~/sh-utils/git-quickpush.sh"

mkcd() {
	mkdir -p "${1}"
	cd "${1}"
}

alias v="nvim"

alias vi="nvim"
alias vim="nvim"

# Navigation
alias gotocode="cd ~/Coding"
alias gotodocs="cd ~/Documents"
alias gotoos="cd ~/Documents/College_Files/Senior/ECS150/"
alias gotoswe="cd ~/Documents/College_Files/Senior/ECS160/"
alias gotoalg="cd ~/Documents/College_Files/Senior/ECS122B/"
alias gotobml="cd ~/Documents/College_Files/Senior/NPB136/"

alias codeos="cd ~/Coding/Classes/Winter26/ECS150/"
alias codeswe="cd ~/Coding/Classes/Winter26/ECS160/"
alias codebml="cd ~/Coding/Classes/Winter26/NPB136/"

alias xc="xclip -selection clipboard"
alias xv="xclip -o"

PATH="/usr/local/go/bin:$PATH"
PATH="$PATH:$(go env GOPATH)/bin"

# This makes wsl not god ugly when showing windows folders
LS_COLORS=$LS_COLORS:'ow=1;34:'
export LS_COLORS

eval "$(starship init zsh)"

# Added by Antigravity CLI installer
export PATH="/home/diego/.local/bin:$PATH"

export EDITOR='nvim'

# Plugins (syntax-highlighting must be last)
# sudo apt install zsh zsh-autosuggestions zsh-syntax-highlighting
source /usr/share/zsh-autosuggestions/zsh-autosuggestions.zsh
source /usr/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
