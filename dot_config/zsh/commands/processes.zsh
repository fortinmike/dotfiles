# Kill process via fuzzy finder
fk() {
  local selection pid
  selection="$(ps -axo pid=,command= | fzf)"
  pid="${selection%% *}"
  [ -n "$pid" ] && kill -9 "$pid"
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
