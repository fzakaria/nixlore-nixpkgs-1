From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] code-cursor: 0.45.8 -> 0.45.11
Date: Fri, 14 Feb 2025 18:09:26 +0000
Message-ID: <382107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382107
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Brings code-cursor up to its current stable release.

> UPDATE (0.45.1-0.45.11): Fixes issue with older agent conversations, indexing stability, downloading incorrect extension versions, missing package on windows, crash on opening long composer sessions, latency on pasting code.
> Also adds MCP support, team-configurable blocklists, fixes Composer stuck on generating issue for some windows builds, exit code 5 crashes, and improves MCP UI. Also several improvements to memory usage.

Built and run on x86_64-linux and aarch64-Darwin.

`nixpkgs-review` shows no downstream packages affected.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/382107
base-commit: 795a271ba11f5a7875e314d2d197a7bd361e695f
