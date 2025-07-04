From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add claude-code, leanexplore, lean-lsp-mcp, and openai-agents packages
Date: Fri, 04 Jul 2025 08:41:50 +0000
Message-ID: <422340.r2986120821@nixpkgs.nixlore.dev>
In-Reply-To: <422340@nixpkgs.nixlore.dev>
References: <422340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422340#pullrequestreview-2986120821
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull Request Overview

This PR introduces four new or updated Nix package expressions for AI-focused tooling and theorem-proving workflows.

- Bump `claude-code` from 1.0.41 to 1.0.43
- Add `openai-agents` Python SDK (v0.1.0)
- Add `lean-explore` semantic search tool (v0.3.0)
- Add `lean-lsp-mcp` Model Context Protocol server (v0.3.0)

### Reviewed Changes

Copilot reviewed 4 out of 5 changed files in this pull request and generated 3 comments.

| File                                              | Description                                                     |
| ------------------------------------------------- | --------------------------------------------------------------- |
| pkgs/by-name/cl/claude-code/package.nix           | Updated version, source hash, and npmDepsHash for claude-code   |
| pkgs/by-name/op/openai-agents/package.nix         | Added new `openai-agents` Python SDK package                   |
| pkgs/by-name/le/leanexplore/package.nix           | Added new `lean-explore` application with dependencies         |
| pkgs/by-name/le/lean-lsp-mcp/package.nix          | Added new `lean-lsp-mcp` MCP server and embedded `leanclient`   |

Files not reviewed (1)
* **pkgs/by-name/cl/claude-code/package-lock.json**: Language not supported

Comments suppressed due to low confidence (2)
**pkgs/by-name/le/leanexplore/package.nix:9**
* The package name uses "lean-explore" but mainProgram is set to "leanexplore". Align pname and mainProgram to avoid mismatches in the installed executable name.
```
  pname = "lean-explore";
```
**pkgs/by-name/le/leanexplore/package.nix:41**
* This comment refers to openai-agents being missing, but this PR adds that package. Consider updating or removing the comment and re-enabling runtime dependency checks if appropriate.
```
  # Disable runtime dependencies check due to missing openai-agents package
```
