From: "redxtech" <redxtech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [WIP] mercury-browser-bin: init at 122.0.2
Date: Wed, 18 Oct 2023 10:54:15 +0000
Message-ID: <261805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261805
X-GitHub-Login: redxtech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

**Project description:**

Mercury is a firefox fork that implements patches that focus on speed, security, and privacy.

**Highlights:**
* Compiler optimizations include AVX, AES, LTO and PGO.
* Learn more about these compiler optimizations and how they work [Here](https://thorium.rocks/optimizations).
* [Patches and UI changes](https://github.com/Alex313031/Mercury/blob/main/docs/PATCHES.md) that enhance useability, and strengthen privacy/security.
Many of these come from LibreWolf, Waterfox, PlasmaFox, and GNU IceCat

**Homepage:** https://thorium.rocks/mercury

Thanks to @ProminentRetail for the initial `package.nix` file.

Closes #255399

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/261805
base-commit: c5c37f5b0c64c40da903b875c132bbbba6093de5
