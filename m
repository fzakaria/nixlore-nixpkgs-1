From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libspectre: 0.2.7 -> 0.2.12
Date: Sun, 19 Nov 2023 18:16:46 +0000
Message-ID: <268549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268549
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

https://gitlab.freedesktop.org/libspectre/libspectre/-/blob/0.2.12/NEWS

Bump from the old 0.2.7 (2012) release to 0.2.12 (2023).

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
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

----

Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  61 packages built:

- cantor
- cinnamon.xreader
- deco
- deepin.deepin-reader
- denemo
- enlightenment.econnman
- enlightenment.ecrire
- enlightenment.efl
- enlightenment.enlightenment
- enlightenment.ephoto
- enlightenment.evisum
- enlightenment.rage
- enlightenment.terminology
- evince
- evince.dev
- evince.devdoc
- farge
- feh
- feh.doc
- feh.man
- fontpreview
- glom
- glom.dev
- glom.devdoc
- glom.doc
- glom.lib
- gnome.sushi
- hqplayer-desktop
- hqplayer-desktop.doc
- imlib2Full
- imlib2Full.bin
- imlib2Full.dev
- kile
- labplot
- libsForQt5.okular
- libspectre
- manga-cli
- mate.atril
- multilockscreen
- nsxiv
- nsxiv.doc
- nsxiv.man
- phosh
- phosh-mobile-settings
- pqiv
- python310Packages.pythonefl
- python310Packages.pythonefl.dist
- python310Packages.pywal
- python310Packages.pywal.dist
- python311Packages.pythonefl
- python311Packages.pythonefl.dist
- pywal (python311Packages.pywal)
- pywal.dist (python311Packages.pywal.dist)
- qiv
- qpdfview
- stylish
- sxiv
- vimPlugins.openscad-nvim
- wpgtk
- wpgtk.dist
- zathura

---
GitHub: https://github.com/NixOS/nixpkgs/pull/268549
base-commit: 2cc73b2b7cabeb0639e55e39b24b572adb8298ed
