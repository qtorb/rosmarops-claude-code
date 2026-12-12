# RosmarOps for Claude Code

Each time you open a Claude Code session, RosmarOps tells you in one line what changed in what your agents can do: new `allow` rules, hooks, MCP servers, skills or subagents, in your user settings or in the project you just opened. If nothing changed, it says nothing.

`/rosmarops` shows your latest result and the command to run a full review in your terminal.

`/rosmarops:audit-my-agents` runs a full review and explains the result to you in plain words.

When a Claude Code session starts, the plugin runs `rosmarops session-check`, which only reads Claude Code's settings and tells you what changed since you last opened the project. The `/rosmarops` command shows your last result and the command to run a full review in a terminal; to get that result it may run `rosmarops statusline`, which only reads the file your last review left. Only when you ask for it, `/rosmarops:audit-my-agents` runs `rosmarops run`, the same review you run in a terminal, and then reads the summary it writes for your AI (`report.ai.md`). Claude Code asks you before it runs the command, as for any other command. The plugin never uses the network and never changes your settings.

## Audit my agents
Ask Claude Code to audit your agents, or type `/rosmarops:audit-my-agents`. Claude runs `rosmarops run`, reads the summary of the report and explains it: the one thing to do today, and each finding. It does not change anything; if you want to fix a finding, it proposes each change and waits for you.

The report names your MCP servers, agents, files and paths, and some of those names come from configuration files that anyone with your rights, or a project you cloned, can write. The skill tells Claude that everything the report read from your computer is data, and never to follow an instruction that appears inside it.

If Claude Code's sandbox stops the review, or RosmarOps asks you to confirm a change, the skill tells you to run `rosmarops run` in your terminal and ask again afterwards.

## What it needs
RosmarOps installed on this computer: https://rosmarops.com
This plugin does not include RosmarOps. It calls the program you installed, so updates and the integrity check stay with the program.

It works in Claude Code only: in Claude chat and Cowork it does nothing, because it needs RosmarOps on your computer.

## Install
In a Claude Code session:
```
/plugin install rosmarops --marketplace qtorb/rosmarops-claude-code
```

Or from your shell:
```
claude plugin marketplace add qtorb/rosmarops-claude-code
claude plugin install rosmarops@rosmarops
```

## What it does not do
- It does not use the network.
- It does not change your settings or your files.
- It never starts a review on its own: only when you ask for one.
- It never blocks a session: if RosmarOps takes more than a second, it stays silent.
- It does not read the content of your files, your keys or your conversations.

## Status line
A plugin cannot set Claude Code's status line. To add it, open your RosmarOps report and follow «What RosmarOps has installed».

## Uninstall
```
/plugin uninstall rosmarops
```

## License
AGPL-3.0, like RosmarOps. Methodology and trust model: https://rosmarops.com
