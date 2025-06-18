From: "omarjatoi" <omarjatoi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] claude-code: 1.0.24 -> 1.0.29
Date: Wed, 18 Jun 2025 19:17:39 +0000
Message-ID: <417927.c2985434076@nixpkgs.nixlore.dev>
In-Reply-To: <417927@nixpkgs.nixlore.dev>
References: <417927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417927#issuecomment-2985434076
X-GitHub-Login: omarjatoi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirmed that the built binary works as expected
```
[nix-shell:~/.cache/nixpkgs-review/pr-417927]$ ./results/claude-code-aarch64-darwin/bin/claude
╭────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────╮
│                                                                                                                                                            │
│ Do you trust the files in this folder?                                                                                                                     │
│                                                                                                                                                            │
│ /Users/anon/.cache/nixpkgs-review/pr-417927                                                                                                                │
│                                                                                                                                                            │
│ Claude Code may read files in this folder. Reading untrusted files may lead Claude Code to behave in an unexpected ways.                                   │
│                                                                                                                                                            │
│ With your permission Claude Code may execute files in this folder. Executing untrusted code is unsafe.                                                     │
│                                                                                                                                                            │
│ https://docs.anthropic.com/s/claude-code-security                                                                                                          │
│                                                                                                                                                            │
│   1. Yes, proceed                                                                                                                                          │
│ ❯ 2. No, exit                                                                                                                                              │
│                                                                                                                                                            │
╰────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────╯
   Enter to confirm · Esc to exit
```
