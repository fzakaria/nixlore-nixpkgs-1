From: "SullivanNagler" <SullivanNagler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: PACKAGENAME
Date: Wed, 27 Nov 2024 13:52:28 +0000
Message-ID: <359584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359584
X-GitHub-Login: SullivanNagler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

1. failed rebuild switch

## Build log

Build Log
<pre>
sudo nixos-rebuild switch
this derivation will be built:
  /nix/store/3dswk0nq4qi89y24cqp3fm2ysw594kq7-nixos-rebuild.drv
these 2 paths will be fetched (0.02 MiB download, 0.07 MiB unpacked):
  /nix/store/x09cv5skyv8kcx8f0mjz429ap2k752nh-install-shell-files
  /nix/store/z50gnrdklgq4sfq59z2sw80mbnr9nrk3-stdenv-linux
copying path '/nix/store/x09cv5skyv8kcx8f0mjz429ap2k752nh-install-shell-files' from 'https://cache.nixos.org'...
copying path '/nix/store/z50gnrdklgq4sfq59z2sw80mbnr9nrk3-stdenv-linux' from 'https://cache.nixos.org'...
building '/nix/store/3dswk0nq4qi89y24cqp3fm2ysw594kq7-nixos-rebuild.drv'...
/nix/store/z50gnrdklgq4sfq59z2sw80mbnr9nrk3-stdenv-linux/setup: line 1072: /nix/store/andg6mzrnmz1nvfchgrzls6mw6xypl4j-nixos-rebuild/bin/nixos-rebuild: No such file or directory
error: builder for '/nix/store/3dswk0nq4qi89y24cqp3fm2ysw594kq7-nixos-rebuild.drv' failed with exit code 1
building Nix...
nix-instantiate: error while loading shared libraries: /nix/store/rlmyizjw96rfpi544511lqbsdqdjsrcb-keyutils-1.6.3-lib/lib/libkeyutils.so.1: file too short
building the system configuration...
nix-build: error while loading shared libraries: /nix/store/rlmyizjw96rfpi544511lqbsdqdjsrcb-keyutils-1.6.3-lib/lib/libkeyutils.so.1: file too short
</pre>

## Additional context
system.stateVersion = "24.11";

## Metadata
``` 
nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.60, NixOS, 24.05 (Uakari), 24.05.6565.689fed12a013`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.8`
 - channels(root): `"nixos-24.11, nixos-save-24.05, unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
## Notify maintainers

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc
Hello ! The gen 170 is okay not the next, i can not rebuild since :
![image](https://github.com/user-attachments/assets/43327f95-9df9-4c21-b6eb-85e56f4d49b5)

It’s been 3 month i’ve been using nixos, it’s possibly a skill issue.
Thx for the help,
Sullivan

---
GitHub: https://github.com/NixOS/nixpkgs/issues/359584
