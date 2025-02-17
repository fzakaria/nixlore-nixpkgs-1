From: "jljox" <jljox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] upbound-main: 0.38.0-0.rc.0.29.g59359e0 -> 0.39.0-0.rc.0.12.gfb799fcb
Date: Mon, 17 Feb 2025 02:04:44 +0000
Message-ID: <382718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382718
X-GitHub-Login: jljox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

- `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`
```
--------- Report for 'aarch64-darwin' ---------
1 package built:
upbound-main

[nix-shell:~/.cache/nixpkgs-review/rev-ac572b56ed91074a0362162d661484b2b82d8295]$ tree ./results/upbound-main-aarch64-darwin/
./results/upbound-main-aarch64-darwin/
├── bin
│   ├── docker-credential-up
│   └── up
└── share
    └── bash-completion
        └── completions
            └── up

5 directories, 3 files

[nix-shell:~/.cache/nixpkgs-review/rev-ac572b56ed91074a0362162d661484b2b82d8295]$ ./results/upbound-main-aarch64-darwin/bin/up version
Client:
  Version:     v0.39.0-0.rc.0.12.gfb799fcb
  Go Version:  go1.23.6
  Git Commit:  fb799fcb
  OS/Arch:     darwin/arm64
Server:
  Crossplane Version:        v1.18.0-up.1
  Spaces Controller Version: Upbound Cloud Managed

```
- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [25.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/382718
base-commit: 58ffcf28546112a95768d21d678799918dfb1e92
