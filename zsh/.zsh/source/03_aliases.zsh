
#
# 03_aliases.zsh
#
# Aliases
#



# flatpak aliases
alias bottles="flatpak run com.usebottles.bottles"


# Make ls more friendly
# 
# REPLACED BY eza command (alias in this file)
#
# alias ls="${aliases[ls]:-ls} -h --group-directories-first"
# if [ -x "$(command -v dircolors)" ]; then
#     if [[ -s "$HOME/.dir_colors" ]]; then
#         eval "$(dircolors --sh "$HOME/.dir_colors")"
#     else
#         eval "$(dircolors --sh)"
#     fi
#     alias ls="${aliases[ls]:-ls} --color=auto"
# else
#     alias ls="${aliases[ls]:-ls} -F"
# fi

#
# Most of the rest of the aliases are from prezto
#

# Disable correction.
alias ack='nocorrect ack'
alias cd='nocorrect cd'
alias cp='nocorrect cp'
alias grep='nocorrect grep'
alias man='nocorrect man'
alias mkdir='nocorrect mkdir'
alias mv='nocorrect mv'
alias rm='nocorrect rm'

# Disable globbing.
alias bower='noglob bower'
alias fc='noglob fc'
alias find='noglob find'
alias ftp='noglob ftp'
alias history='noglob history'
alias locate='noglob locate'
alias rake='noglob rake'
alias rsync='noglob rsync'
alias scp='noglob scp'
alias sftp='noglob sftp'

# Define general aliases.
alias _='sudo'

alias mkdir="${aliases[mkdir]:-mkdir} -p"

# eza
# Replace ls with eza
if ! [ -x "$(command -v eza)" ]; then
  echo 'Warning: eza is not installed. eza is the ls replacement.' >&2
else
  # Define the eza command (ls replacement)
  #  --group shows the user group
  EZA_COMMAND="eza --long --group --group-directories-first --header --git --icons=auto"
  alias eza="$EZA_COMMAND"

  # la: include hidden files
  alias la="eza --all"
  # lt: compact two-level tree (skips the eza alias, so no long listing)
  alias lt="command eza --tree --level=2 --group-directories-first --icons=auto"
fi

# ls: use eza, and show dotfiles when a directory has nothing else in it
# Keep this below the block above, so that it picks up the eza alias
if (( $+commands[eza] )); then
  function ls {
      local arg dir all=0
      local -a paths visible
      for arg in "$@"; do
          case $arg in
              --all|--almost-all) all=1 ;;
              --*) ;;
              -*[aA]*) all=1 ;;
              -*) ;;
              *) paths+=("$arg") ;;
          esac
      done

      if (( ! all && $#paths <= 1 )); then
          dir=${paths[1]:-.}
          visible=("$dir"/*(N[1]))
          [[ -d $dir ]] && (( ! $#visible )) && set -- --all "$@"
      fi
      eza "$@"
  }
  alias ll="ls"
fi

# bat
# bat is a cat replacement
if ! [ -x "$(command -v bat)" ]; then
  echo 'Warning: bat is not installed. bat is the cat replacement.' >&2
else
  alias bat="bat --theme='OneHalfLight'"
fi

# Resource Usage
alias df='df -kh'
alias du='du -kh'

# android adb is relocated to XDG_DATA_HOME (see .profile)
alias adb='HOME="$XDG_DATA_HOME"/android adb'
