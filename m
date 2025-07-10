From: "benjaminkitt" <benjaminkitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] claude-squad: init at 1.0.10
Date: Thu, 10 Jul 2025 21:21:02 +0000
Message-ID: <424155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424155
X-GitHub-Login: benjaminkitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

- Adds the Claude Squad CLI tool to nixpkgs
- Version 1.0.10 (latest release)
- Terminal application for managing multiple AI coding agents in isolated workspaces

## Description

Claude Squad is a Go-based CLI tool that allows users to manage multiple AI coding agents (like Claude Code, Codex, Gemini, and Aider) in isolated workspaces using tmux and git worktrees. This enables working on multiple tasks simultaneously with different AI assistants.

### Key features:
- Background task completion
- Isolated git workspaces using git worktrees  
- Terminal UI for managing AI coding sessions
- Support for multiple AI coding assistants
- Uses tmux for session isolation

### Dependencies:
- tmux (for session management)
- gh (GitHub CLI)

## Test plan

- [x] Built successfully with `nix-build -A claude-squad`
- [x] Binary works correctly (`cs version` returns expected output)  
- [x] Help command shows proper usage information
- [x] Package follows nixpkgs conventions for Go modules
- [x] Located in appropriate `pkgs/by-name/cl/claude-squad/` directory

🤖 Generated with [Claude Code](https://claude.ai/code)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/424155
base-commit: 169bb5236c8575566f08f96053762f28ad41a76b
