From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "nixos/podman: use given package for dockerCompat"
Date: Sat, 03 Aug 2024 17:26:34 +0000
Message-ID: <332032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332032
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

This reverts commit df74ebcabb0252fa5e0a8a5d803d1e9d042ad3fb, which breaks eval when Podman is enabled [0].

I take full responsibility for merging this without looking too closely nor running the NixOS test.

[0]: https://github.com/NixOS/nixpkgs/commit/df74ebcabb0252fa5e0a8a5d803d1e9d042ad3fb#commitcomment-145003824

## Things done

- Built on platform(s)
  - (n/a, but evals now)
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/332032
base-commit: d42813c774dc2fe5a6b81884047fbcf6cb9163f2
