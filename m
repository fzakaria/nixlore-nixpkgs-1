From: "wvhulle" <wvhulle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] Add claude-code, leanexplore, lean-lsp-mcp, and openai-agents packages
Date: Fri, 04 Jul 2025 08:40:40 +0000
Message-ID: <422340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422340
X-GitHub-Login: wvhulle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary
- Add claude-code package with updated version (1.5.0 -> 1.5.1)
- Add leanexplore package for Lean 4 theorem prover search functionality
- Add lean-lsp-mcp package for Model Context Protocol integration with Lean
- Add openai-agents package for multi-agent AI workflows

## Package Details

### claude-code
- Updated from version 1.5.0 to 1.5.1
- Anthropic's official CLI tool for Claude AI
- Provides interactive coding assistance and file operations

### leanexplore
- Version 0.3.0
- Search engine for Lean 4 declarations with semantic search capabilities
- Includes MCP server support for programmatic interaction
- Enables AI-driven mathematical research and theorem proving

### lean-lsp-mcp
- Version 0.3.0
- Model Context Protocol server for Lean theorem prover integration
- Provides AI assistants access to Lean functionality
- Includes leanclient dependency for Lean server communication

### openai-agents
- Version 0.1.0
- Lightweight framework for multi-agent AI workflows
- Provider-agnostic support for OpenAI APIs and 100+ other LLMs
- Features include agents, handoffs, guardrails, and function tools

## Test plan
- [x] All packages build successfully using nix-build
- [x] Package dependencies are properly resolved
- [x] lean-lsp-mcp and leanexplore integration tested
- [x] claude-code CLI functionality verified

🤖 Generated with [Claude Code](https://claude.ai/code)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/422340
base-commit: 4b238468026038d536f0552460f48e26613db622
