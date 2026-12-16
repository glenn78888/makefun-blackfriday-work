#!/bin/bash
source "$HOME/makefun-blackfriday-work/bin/env.sh"
n="$1"; pf="$2"
cd "$REPO"
claude -p --resume "$SID" --permission-mode acceptEdits --add-dir "$MAKEFUN_KIT" \
  --allowedTools Read Write Edit Glob Grep WebSearch WebFetch "Bash(node:*)" "Bash(git:*)" "Bash(ls:*)" "Bash(sips:*)" "Bash(file:*)" "Bash(du:*)" "Bash(wc:*)" "Bash(mkdir:*)" \
  --disallowedTools "Bash(*makefun.mjs submit*)" "Bash(node:*makefun.mjs submit*)" "Bash(*makefun submit*)" "Bash(cp:*)" "Bash(mv:*)" "Bash(sed:*)" "Bash(cat:*)" "Bash(tee:*)" "Bash(echo:*)" "Bash(printf:*)" "Bash(python:*)" "Bash(python3:*)" "Bash(touch:*)" "Bash(env:*)" "Bash(printenv:*)" "Bash(set:*)" "Bash(export:*)" \
    "Read(//Users/a1/.claude/settings.json)" "Read(//Users/a1/.claude/settings.local.json)" "Read(//Users/a1/.zshrc)" "Read(//Users/a1/.makefun/**)" "Read(//Users/a1/makefun-cover/**)" \
  --output-format json < "$pf" > "$W/logs/round-$n.json" 2> "$W/logs/round-$n.err"
echo "exit $?" >> "$W/logs/round-$n.err"
echo done > "$W/logs/round-$n.done"
