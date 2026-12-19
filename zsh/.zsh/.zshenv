#
#.zshenv

# Added by Unsloth installer
export PATH="/home/destin/.local/bin:$PATH"

# Claude Code: pass unmatched globs through (like bash) instead of erroring
[[ -n $CLAUDECODE ]] && setopt NO_NOMATCH
