From: "eldritch-cookie" <eldritch-cookie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nvim-treesitter update.py fails if ran directly
Date: Sun, 31 Mar 2024 13:11:49 +0000
Message-ID: <300471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300471
X-GitHub-Login: eldritch-cookie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
i was unable to run the update.py script inside of pkgs/applications/editors/vim/plugins/nvim-treesitter

### Steps To Reproduce
Steps to reproduce the behavior:
1. ./pkgs/applications/editors/vim/plugins/nvim-treesitter/update.py

### Expected behavior
the script should run without errors

### Screenshots

### Additional context
i wanted to update the nvim-treesitter grammars as some grammars like for instance norg-meta are packaged but aren't included in nvim-treesitter.withAllGrammars

### Notify maintainers
@figsoda @jonringer @softinio @yu-re-ka

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.22, NixOS, 24.05 (Uakari), 24.05.20240327.2726f12`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/nix/store/y45vqv6pa8bhgag1dw86rvi6rk55xhxn-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/300471
