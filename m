From: "Svenum" <Svenum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Plasmashell needs long to start (Plasma6)
Date: Sat, 09 Mar 2024 23:47:59 +0000
Message-ID: <294595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294595
X-GitHub-Login: Svenum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When I login  the screen stays black but the cursor appears, so does an window if I open it with shortcuts or KRunner. That means to me that Kwin is running but no Plasmashell.

### Steps To Reproduce
Steps to reproduce the behavior:
1. enable plasma6
2. login

### Expected behavior
The Plasmashell should start. and the panels and background should appear

### Additional context
- I tryed on three machines and with Plasma on Wayland and X11.
- all machines have an Nvidia GPU with nvidia driver
- all machines have sddm with wayland enabled

### Notify maintainers
@K900
@ilya-fedin
@LunNova
@mjm
@NickCao
@SuperSandro2000
@ttuegel

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.7.7, NixOS, 24.05 (Uakari), 24.05.20240306.9df3e30`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-23.05"`
 - nixpkgs: `/nix/store/gig8j85kj7ybjy3ksn6k3aich8j2k59y-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/294595
