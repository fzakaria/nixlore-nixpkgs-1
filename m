From: "stephen-huan" <stephen-huan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] kanji-stroke-order-font: 4.003 -> 4.004
Date: Fri, 03 May 2024 03:48:52 +0000
Message-ID: <308702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308702
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

From `result/share/doc/kanji-stroke-order/readme_en_v4.004.txt`.
```
CHANGELOG
2020/09/09  4.004 Corrections and improvements reported by users.
                  Added more glyphs
                  Jōyō and other common use kanji that have changed:
                    U+96E2 離 Corrected appearance
                  Non-Jōyō kanji that have changed:
                    U+5699 嚙 Added
                    U+6372 捲 Corrected orientation of strokes 4 and 5. Improved appearance.
                    U+6414 搔 Added
                    U+6EBA 溺 Corrected start location of strokes 7, 8, 12 and 13
                    U+717D 煽 Corrected start location of strokes 11 and 14
                    U+7FDF 翟 Corrected appearance
                    U+7FF0 翰 Corrected start location of strokes 13 and 16
                    U+9019 這 Corrected appearance
```
Unfortunately the [Debian package](https://salsa.debian.org/fonts-team/fonts-kanjistrokeorders/) is still at `4.003`. Checking [repology](https://repology.org/project/fonts:kanjistrokeorders/versions) and going through the up-to-date packages
- [AUR](https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=ttf-kanjistrokeorders)
- [Gentoo](https://gitweb.gentoo.org/repo/gentoo.git/tree/media-fonts/kanjistrokeorders/kanjistrokeorders-4.004.ebuild)
- [OpenBSD](https://github.com/openbsd/ports/blob/master/fonts/ja-kanjistrokeorders-ttf/Makefile)
- [Terra](https://github.com/terrapkg/packages/blob/f40/anda/fonts/kanjistrokeorders/kanjistrokeorders-fonts.spec)

show all of them either use the Google Drive or Dropbox link provided on the homepage. It seems relatively stable.

If necessary I can mirror on my personal website or GitHub.

Result of `nixpkgs-review pr 308702` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- kanji-stroke-order-font

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) (or backporting [23.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md) and [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/308702
base-commit: b6e1c60857b162faf6cc8872ff26ae7ac5ca4ac7
