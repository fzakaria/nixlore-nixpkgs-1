From: "TheArcaneBrony" <TheArcaneBrony@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Chafa: missing librsvg/librsvg2 - missing SVG support
Date: Fri, 25 Oct 2024 19:50:47 +0000
Message-ID: <351263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/351263
X-GitHub-Login: TheArcaneBrony
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Chafa is not built with SVG support.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Run `chafa ./something.svg`
2. Get error ("Unknown file format")

### Expected behavior
SVG is drawn in the terminal

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers

@r-ryantm (last commit)
@mogorman (maintainer as per meta.maintainers)

### Metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.11.2, NixOS, 24.11 (Vicuna), 24.11.20241009.5633bcf`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.0
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/Rory/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/Rory/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/Rory/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/Rory/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/cfl6rqw64ndbh2m0qapg410jf4xmycia-lix-2.91.0/share`
 - nixpkgs: `/nix/store/60sn02zhawl3kwn0r515zff3h6hg6ydz-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/351263
