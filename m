From: "ryand56" <ryand56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: nixt
Date: Sat, 23 Nov 2024 06:41:08 +0000
Message-ID: <358329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/358329
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

1. build *nixt*

## Build log

Build Log
```
last 20 log lines:
┃        > Running phase: unpackPhase
┃        > unpacking source archive /nix/store/ai1il4g5bsym436pk1r9w7n53kbmliy5-source
┃        > source root is source/libnixt
┃        > Running phase: patchPhase
┃        > Running phase: updateAutotoolsGnuConfigScriptsPhase
┃        > Running phase: configurePhase
┃        > mesonConfigurePhase flags: --prefix=/nix/store/mllzm1v9172l9b5i8xm695gjar673nag-nixt-2.5.1 --libdir=/nix/store/mllzm1v9172l9b5i8xm695gjar673nag-nixt-2.5.1/lib…
┃        > The Meson build system
┃        > Version: 1.6.0
┃        > Source dir: /build/source/libnixt
┃        > Build dir: /build/source/libnixt/build
┃        > Build type: native build
┃        > Project name: nixt
┃        > Project version: 2.5.1
┃        > C compiler for the host machine: gcc (gcc 13.3.0 "gcc (GCC) 13.3.0")
┃        > C linker for the host machine: gcc ld.bfd 2.43.1
┃        >
┃        > meson.build:1:0: ERROR: Compiler g++ cannot compile programs.
```
## Additional context

Probably just an issue with my machine since it builds fine on Hydra, but I'm not sure what's causing this.

## Metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.11.7-xanmod1, NixOS, 25.05 (Warbler), 25.05.20241119.23e89b7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.1
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/ryand/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/ryand/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/ryand/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/ryand/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/8w4f6m8h1ij25sq7v6860549w5gilk05-lix-2.91.1/share`
 - nixpkgs: `/nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source`

## Notify maintainers

@inclyc @Ruixi-rebirth @Aleksanaa @redyf

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/358329
