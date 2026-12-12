#!/bin/sh
# BV-253 §A.7: the plugin carries nothing that runs code beyond its one hook.
# It fails if bin/ exists, if plugin.json declares anything but the keys of
# §A.1, or if hooks/hooks.json is anything but the SessionStart hook of §A.3.
set -eu
cd "$(dirname "$0")/.."
status=0
if [ -e bin ]; then echo "FAIL: bin/ exists"; status=1; fi
keys=$(jq -r 'keys_unsorted | sort | join(",")' .claude-plugin/plugin.json)
want="author,description,displayName,homepage,license,name,repository,version"
if [ "$keys" != "$want" ]; then echo "FAIL: plugin.json keys $keys, want $want"; status=1; fi
hooks=$(jq -c '.' hooks/hooks.json)
want_hooks='{"hooks":{"SessionStart":[{"hooks":[{"type":"command","command":"rosmarops","args":["session-check"],"timeout":3}]}]}}'
if [ "$hooks" != "$want_hooks" ]; then echo "FAIL: hooks.json is $hooks"; status=1; fi
for d in agents commands monitors; do
  if [ -e "$d" ]; then echo "FAIL: $d/ exists"; status=1; fi
done
# The skills are only text: skills/ holds the plugin's two skills, each a
# folder with one SKILL.md and nothing else (no scripts). RosmarOps checks the
# same in the installed copy before it recognises the plugin as its own.
if [ -d skills ]; then
  for d in skills/* skills/.[!.]*; do
    [ -e "$d" ] || continue
    case "$d" in
      skills/rosmarops|skills/audit-my-agents) ;;
      *) echo "FAIL: $d is not one of the plugin's skills"; status=1; continue ;;
    esac
    if [ -L "$d" ] || [ ! -d "$d" ]; then echo "FAIL: $d is not a folder"; status=1; continue; fi
    content=$(ls -A "$d")
    if [ "$content" != "SKILL.md" ] || [ -L "$d/SKILL.md" ] || [ ! -f "$d/SKILL.md" ]; then
      echo "FAIL: $d holds more than SKILL.md"; status=1
    fi
  done
fi
for f in .mcp.json .lsp.json; do
  if [ -e "$f" ]; then echo "FAIL: $f exists"; status=1; fi
done
[ "$status" -eq 0 ] && echo "ok: plugin shape"
exit "$status"
