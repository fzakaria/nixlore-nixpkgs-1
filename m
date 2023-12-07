From: "sevanspowell" <sevanspowell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] glfw: Fix MinGW Build
Date: Thu, 07 Dec 2023 13:23:32 +0000
Message-ID: <272684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272684
X-GitHub-Login: sevanspowell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

- Adjust build inputs and CMake flags to support cross-compilation of GLFW from Linux to Windows (using MinGW).

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] x86_64-linux.pkgsCross.mingwW64
  - [x] aarch64-linux.pkgsCross.mingwW64
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`.
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

@MarcWeber @Twey

---
GitHub: https://github.com/NixOS/nixpkgs/pull/272684
base-commit: 26117abbca9b30e96c001d3aaf2eab79c8b3b808
