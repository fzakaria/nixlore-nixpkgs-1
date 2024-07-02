From: "Nubca" <Nubca@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Wallpaper previously working via "services.xserver.desktopManager.wallpaper.mode" quit working after update.
Date: Tue, 02 Jul 2024 01:42:04 +0000
Message-ID: <323923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/323923
X-GitHub-Login: Nubca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Though the associated feh command works fine in the terminal, this option has stopped working despite no changed to the wallpaper was made. If I manually set it, the wallpaper requires manual setting again upon reboot.

I have talked to other users who can no longer get this option to work either. This issue persists on all three machines that I manage.

https://github.com/NixOS/nixpkgs/commits/nixos-24.05/nixos/modules/services/x11/desktop-managers/default.nix

### Steps To Reproduce
Steps to reproduce the behavior:
1. ... Reboot
2. ...
3. ...

### Expected behavior
Wallpaper to display as it did previously.

### Notify maintainers
@jtojnar

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

 ```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.36, NixOS, 24.11 (Vicuna), 24.11.20240629.2741b4b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.4`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/g83ji892byw4wd81rmb14v69yrhq408s-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/323923
