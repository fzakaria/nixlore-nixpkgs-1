From: "michaeladler" <michaeladler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] opensc: 0.25.1 -> 0.26.0
Date: Tue, 01 Oct 2024 08:08:30 +0000
Message-ID: <345666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345666
X-GitHub-Login: michaeladler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Security fixes**:

https://github.com/advisories/GHSA-3q68-hm47-94vg: Usage of uninitialized values in libopensc and pkcs15init (https://github.com/OpenSC/OpenSC/pull/3225)
    https://github.com/advisories/GHSA-2mjg-798r-mxwh: Uninitialized values after incorrect check or usage of APDU response values in libopensc (https://github.com/OpenSC/OpenSC/pull/3225)
    https://github.com/advisories/GHSA-cf2w-h975-2fpg: Uninitialized values after incorrect or missing checking return values of functions in libopensc (https://github.com/OpenSC/OpenSC/pull/3225)
    https://github.com/advisories/GHSA-f2v6-mw6x-qmwc: Uninitialized values after incorrect or missing checking return values of functions in pkcs15init (https://github.com/OpenSC/OpenSC/pull/3225)
    https://github.com/advisories/GHSA-9vxw-3j77-cj78: Incorrect handling length of buffers or files in libopensc (https://github.com/OpenSC/OpenSC/pull/3225)
    https://github.com/advisories/GHSA-9c2g-6v5v-57qg: Incorrect handling of the length of buffers or files in pkcs15init (https://github.com/OpenSC/OpenSC/pull/3225)
    https://github.com/advisories/GHSA-mgc5-p43f-72pc: Heap buffer overflow in OpenPGP driver when generating key (https://github.com/OpenSC/OpenSC/pull/3219)

## Things done

Also: move to pkgs/by-name, format, add updateScript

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
  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) (or backporting [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) and [24.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/345666
base-commit: 6733601f454b3e7ad93ba99654ebf7fdb58cfe6c
