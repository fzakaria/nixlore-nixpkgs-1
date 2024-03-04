From: "drakon64" <drakon64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `gamescope`: `bwrap: Can't chdir to /etc/nixos/desktop: No such file or directory`
Date: Mon, 04 Mar 2024 22:32:40 +0000
Message-ID: <293339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293339
X-GitHub-Login: drakon64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Games or applications cannot be run from a Gamescope session. This causes the following error:
`bwrap: Can't chdir to /etc/nixos/desktop: No such file or directory`

### Steps To Reproduce
Steps to reproduce the behavior:
1. Run `gamescope -e -- steam` in a terminal
2. Observe error

### Expected behavior
Steam (or any other application) is launched within a Gamescope session.

### Additional context
Running GNOME on Wayland, NixOS 23.11, NVIDIA proprietary drivers

### Notify maintainers

@nrdxp @pedrohlc @Scrumplex @zhaofengli

### Metadata
```console
[adamc@nixos:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.7.6, NixOS, 23.11 (Tapir), 23.11.4976.79baff8812a0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-23.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/293339
