From: "sestegra" <sestegra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Missing completion on notation package
Date: Fri, 10 May 2024 14:51:51 +0000
Message-ID: <310604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/310604
X-GitHub-Login: sestegra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
After installation notation@1.1.0, shell completion is not available.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install notation@1.1.0
2. Try completion

### Expected behavior
Shell completion should be installed.

### Screenshots
N/A

### Additional context
N/A

### Notify maintainers

@aaronjheng

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.0-105-generic, Ubuntu, 22.04.4 LTS (Jammy Jellyfish), nobuild`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/home/sestegra/.nix-defexpr/channels/nixpkgs`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/310604
