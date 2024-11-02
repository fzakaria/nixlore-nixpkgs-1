From: "6543" <6543@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-firewall-tool: broken with nf_tables
Date: Sat, 02 Nov 2024 14:03:30 +0000
Message-ID: <353129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353129
X-GitHub-Login: 6543
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
use nftables over iptables on your system and try to use the [`nixos-firewall-tool`](https://github.com/NixOS/nixpkgs/blob/nixos-24.05/pkgs/by-name/ni/nixos-firewall-tool/nixos-firewall-tool.sh) to open a port temporary ...

### Steps To Reproduce
Steps to reproduce the behavior:
1. set `networking.nftables.enable = true;` on your nixos
2. open a shell with `nixos-firewall-tool` (`nix shell nixpkgs#nixos-firewall-tool`)
3. try to use it e.g. `sudo nixos-firewall-tool show`, `sudo nixos-firewall-tool open tcp 3000`, ...

### Expected behavior
working ports etc...

### Screenshots
![image](https://github.com/user-attachments/assets/1f228236-cc52-4f2d-8a83-efe629182f5d)

### Additional context
Add any other context about the problem here.

### Notify maintainers

@clerie

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.10.1-zen1, NixOS, 24.05 (Uakari), 24.05.20241031.a500034`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.1
 - nixpkgs: `/nix/store/c73xqpp5pfzfiqfz5d89bn945fqdhgx1-source`

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/353129
