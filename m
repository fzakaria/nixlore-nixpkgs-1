From: "Elias-Ainsworth" <Elias-Ainsworth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: music-player
Date: Tue, 15 Oct 2024 00:11:14 +0000
Message-ID: <348649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348649
X-GitHub-Login: Elias-Ainsworth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build *music-player*
The following should reproduce it:
```console
nix shell nixpkgs#music-player
```
```console
nix-shell -p music-player
```
### Build log
```
error: hash mismatch in fixed-output derivation '/nix/store/gkm3izbr942v43rwddnyiqwcnx1pcc6d-music-player-0.2.0-alpha.14-unstable-2024-08-24-vendor.tar.gz.drv':
        likely URL: (unknown)
         specified: sha256-JmyuA5p6/7jtNuOMWuAuspYYid+dGOeollIlS0DRCIE=
            got:    sha256-SjGcvrbq9zIFdMf9PkLrCa/fBsJgj+yrz/NGfvua8gE=
error: 1 dependencies of derivation '/nix/store/njz4d5f84phn7xbhdz9hk1rs1f090ywp-music-player-0.2.0-alpha.14-unstable-2024-08-24.drv' failed to build
```
### Additional context

Add any other context about the problem here.
none

### Notify maintainers

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.10.11-xanmod1, NixOS, 24.11 (Vicuna), 24.11.20241009.5633bcf`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.0
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/elias-ainsworth/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/elias-ainsworth/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/elias-ainsworth/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/elias-ainsworth/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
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
GitHub: https://github.com/NixOS/nixpkgs/issues/348649
