# Request a graceful exit unless explicitly forced with fk -9
fk() {
  if [[ $# -gt 1 || ( $# -eq 1 && $1 != -9 ) ]]; then
    print -u2 'Usage: fk [-9]'
    return 2
  fi

  local selection pid rest
  selection="$(ps -axo pid=,command= | fzf)" || return
  read -r pid rest <<< "$selection"
  [[ $pid == <1-> ]] || return 1
  kill "$@" "$pid"
}

if [[ "$OSTYPE" == darwin* ]]; then
  # Kill apps via fuzzy finder
  fka() {
    local app
    app="$(osascript -e '
      tell application "System Events" to set appNames to name of (processes where background only is false)
      set the text item delimiters of AppleScript to linefeed
      return appNames as text
    ' | fzf)"
    [ -n "$app" ] && killall "$app"
  }
fi
