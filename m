From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Collisions between vscode and vscodium
Date: Sun, 15 Sep 2024 12:14:07 +0000
Message-ID: <342052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342052
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When I install `vscode` and `vscodium`, I see a long list of warnings in my terminal.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install `vscodium`
2. Install `vscode`

### Expected behavior
No collisions.

### Screenshots
![Снимок экрана от 2024-09-15 15-07-32](https://github.com/user-attachments/assets/99753f56-9445-465e-a684-7e8e6b8d7111)

### Notify maintainers
@eadwu @synthetica @bobby285271 @Enzime

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.51, NixOS, 24.05 (Uakari), 24.05.4974.8f7492cce289`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/342052
