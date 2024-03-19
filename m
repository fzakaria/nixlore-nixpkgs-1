From: "leon-erd" <leon-erd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: BUG: universal-android-debloater gui does not display any font
Date: Tue, 19 Mar 2024 11:54:32 +0000
Message-ID: <297161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297161
X-GitHub-Login: leon-erd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
For me the gui does not display any fonts and is therefore unusable. Happened after update from 0.6.2 → 1.0.2.

### Steps To Reproduce
Steps to reproduce the behavior:
1. run `nix shell github:nixos/nixpkgs/nixos-unstable#universal-android-debloater`
2. run `uad-ng`

### Screenshots
![image](https://github.com/NixOS/nixpkgs/assets/99900077/707b60f2-e430-4eb0-9ac2-a445703974c1)

### Additional context
I'm running Hyprland. I also tested on a friends PC (also Hyprland) and got the same result there.

### Notify maintainers
@KamilaBorowska

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.1, NixOS, 24.05 (Uakari), 24.05.20240316.c75037b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/nix/store/7ay2dd0w41iqvrnkx19v4vf4f5kkxvc2-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/297161
