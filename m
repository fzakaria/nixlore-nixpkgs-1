From: "sdht0" <sdht0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] xorg.*: update
Date: Thu, 15 May 2025 19:31:08 +0000
Message-ID: <407441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407441
X-GitHub-Login: sdht0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using `update.py`.

- Tested that all updated packages build.
- Marked `xf86videoast` as broken. It [doesn't build](https://hydra.nixos.org/eval/1815263?filter=xf86videoast&compare=1815236&full=) on current master. Doesn't seem to be present on [Archlinux](https://archlinux.org/groups/x86_64/xorg-drivers/) either.

oclock: 1.0.5 -> 1.0.6
transset: 1.0.3 -> 1.0.4
twm: 1.0.12 -> 1.0.13.1
xbacklight: 1.2.3 -> 1.2.4
xcompmgr: 1.1.9 -> 1.1.10
xdm: 1.1.16 -> 1.1.17
xhost: 1.0.9 -> 1.0.10
xinit: 1.4.2 -> 1.4.4
xkbevd: 1.1.5 -> 1.1.6
xprop: 1.2.7 -> 1.2.8
xrandr: 1.5.2 -> 1.5.3
xf86-input-keyboard: 2.0.0 -> 2.1.0
xf86-input-synaptics: 1.9.2 -> 1.10.0
xf86-video-fbdev: 0.5.0 -> 0.5.1
xf86-video-geode: 2.11.21 -> 2.18.1
**xf86-video-nouveau: 3ee7cbca -> 1.0.18**
libSM: 1.2.5 -> 1.2.6
libXft: 2.3.8 -> 2.3.9

## Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [25.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/407441
base-commit: ca8177283cad19087c684d4559bb52832db86e47
