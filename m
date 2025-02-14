From: "jljox" <jljox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] upbound-main: 0.38.0-0.rc.0.29.g59359e0 -> 0.39.0-0.rc.0.12.gfb799fcb
Date: Fri, 14 Feb 2025 06:04:00 +0000
Message-ID: <381961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381961
X-GitHub-Login: jljox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**upbound-main: 0.38.0-0.rc.0.29.g59359e0 -> 0.39.0-0.rc.0.12.gfb799fcb**

## Things done

- Manual test after nixpkgs-review
```bash
[nix-shell:~/.cache/nixpkgs-review/rev-a6998f4ded80e31e2a67bd9e217801c654ec8cce/results/upbound-main-aarch64-darwin]$ tree
.
├── bin
│   ├── docker-credential-up
│   └── up
└── share
    └── bash-completion
        └── completions
            └── up

5 directories, 3 files

[nix-shell:~/.cache/nixpkgs-review/rev-a6998f4ded80e31e2a67bd9e217801c654ec8cce/results/upbound-main-aarch64-darwin]$ cd bin/

[nix-shell:~/.cache/nixpkgs-review/rev-a6998f4ded80e31e2a67bd9e217801c654ec8cce/results/upbound-main-aarch64-darwin/bin]$ lla
.r-xr-xr-x  32M root  1 Jan  1970  docker-credential-up
.r-xr-xr-x 127M root  1 Jan  1970  up

[nix-shell:~/.cache/nixpkgs-review/rev-a6998f4ded80e31e2a67bd9e217801c654ec8cce/results/upbound-main-aarch64-darwin/bin]$ ./up version
unable to get crossplane version. Is your kubecontext pointed at a control plane?
unable to get spaces version. Is your kubecontext pointed at a Space?
Client:
  Version:     v0.38.0-0.rc.1.4.g69633333
  Go Version:  go1.23.6
  Git Commit:  69633333
  OS/Arch:     darwin/arm64
Server:
  Crossplane Version:        unknown
  Spaces Controller Version: unknown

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
GitHub: https://github.com/NixOS/nixpkgs/pull/381961
base-commit: f5de1942e824ec5d83fdc3a6b2866149a6e401ed
