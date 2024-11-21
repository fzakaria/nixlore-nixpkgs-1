From: "Chwiggy" <Chwiggy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: nixos-option
Date: Thu, 21 Nov 2024 08:37:44 +0000
Message-ID: <357822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/357822
X-GitHub-Login: Chwiggy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

1. build nixos-option from nixos-unstable on revision 23e89b7da85c3640bbc2173fe04f4bd114342367

## Build log

Build Log
```
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/gk2qs90xfhv0h19h8dca9hn9j3wkix6f-nixos-option
source root is nixos-option
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
mesonConfigurePhase flags: --prefix=/nix/store/z3bnffna084is69k0qn2jhimjshav2gm-nixos-option --libdir=/nix/store/z3bnffna084is69k0qn2jhimjshav2gm-nixos-option/lib --libexecdir=/nix/store/z3bnffna084is69k0qn2jhimjshav2gm-nixos-option/libexec --bindir=/nix/store/z3bnffna084is69k0qn2jhimjshav2gm-nixos-option/bin --sbindir=/nix/store/z3bnffna084is69k0qn2jhimjshav2gm-nixos-option/sbin --includedir=/nix/store/z3bnffna084is69k0qn2jhimjshav2gm-nixos-option/include --mandir=/nix/store/z3bnffna084is69k0qn2jhimjshav2gm-nixos-option/share/man --infodir=/nix/store/z3bnffna084is69k0qn2jhimjshav2gm-nixos-option/share/info --localedir=/nix/store/z3bnffna084is69k0qn2jhimjshav2gm-nixos-option/share/locale -Dauto_features=enabled -Dwrap_mode=nodownload --buildtype=plain
The Meson build system
Version: 1.6.0
Source dir: /build/nixos-option
Build dir: /build/nixos-option/build
Build type: native build
Project name: nixos-option
Project version: 0.1.6
C++ compiler for the host machine: g++ (gcc 13.3.0 "g++ (GCC) 13.3.0")
C++ linker for the host machine: g++ ld.bfd 2.43.1
Host machine cpu family: x86_64
Host machine cpu: x86_64
Found pkg-config: YES (/nix/store/f1gamyykr0f8n4afy910ass2jx2g9zkv-pkg-config-wrapper-0.29.2/bin/pkg-config) 0.29.2
Run-time dependency nix-main found: YES 2.18.9
Run-time dependency nix-store found: YES 2.18.9
Run-time dependency nix-expr found: YES 2.18.9
Run-time dependency nix-cmd found: YES 2.18.9
Did not find CMake 'cmake'
Found CMake: NO
Run-time dependency nix-flake found: NO (tried pkgconfig)

meson.build:10:16: ERROR: Dependency "nix-flake" not found, tried pkgconfig

A full log can be found at /build/nixos-option/build/meson-logs/meson-log.txt

```
## Additional context

`nixos-rebuild switch` fails after the attempt to build nixos-option fails

## Metadata

## Notify maintainers

There are no maintainers listed, tagging @Mic92 instead as the person who last touched nix-option

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/357822
