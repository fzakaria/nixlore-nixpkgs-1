From: "arximboldi" <arximboldi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `smplayer` and `vlc` do not run under GNOME Wayland
Date: Wed, 22 May 2024 14:34:37 +0000
Message-ID: <313695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/313695
X-GitHub-Login: arximboldi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
These two video players do not work under wayland. The application just closes immediately. For example:
```
$ vlc
VLC media player 3.0.20 Vetinari (revision 3.0.20-0-g6f0d0ab126b)
```
And just closes.

Other video players that do work fine are `umpv` or the Gnome Videos app. 

I am using Wayland with Gnome. The programs work properly under Gnome with Xorg or other Xorg based desktop environments.

### Expected behavior
The program opens and works properly.



### Notify maintainers

@AndersonTorres
@pcasaretto

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.86, NixOS, 23.11 (Tapir), 23.11.6359.53a2c32bc66f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-23.11, nixos-18.03-18.03, nixos-18.09-18.09, nixos-19.03-19.03, nixos-19.09-19.09, nixos-20.03-20.03, nixos-20.09-20.09, nixos-21.11-21.11, nixos-22.05-22.05, nixos-22.11-22.11, nixos-23.05-23.05, nixos-23.11-23.11, nixos-unstable"`
 - channels(raskolnikov): `"nixgl, nixpkgs"`
 - nixpkgs: `/home/raskolnikov/.nix-defexpr/channels/nixpkgs`

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/313695
