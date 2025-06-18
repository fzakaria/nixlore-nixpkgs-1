From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] perlPackages.CryptX: 0.080 -> 0.087
Date: Wed, 18 Jun 2025 21:05:56 +0000
Message-ID: <417960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417960
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes CVE-2025-40914.

Changes:
https://metacpan.org/release/MIK/CryptX-0.087/source/Changes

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
  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [Nixpkgs 25.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes/rl-2511.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/doc/manual/release-notes/rl-2505.section.md) Nixpkgs Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
- [NixOS 25.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2511.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) NixOS Release notes)
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md), [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md), [maintainers/README.md](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md) and other contributing documentation in corresponding paths.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 417960`
Commit: `48f276fab4e3bf3e8ea100cc0ed143cf4a99283b`

---
### `x86_64-linux`

  :white_check_mark: 37 packages built:

- almanah
- dkimproxy
- evolution
- evolution-ews
- evolutionWithPlugins
- kpcli
- perl538Packages.CryptJWT
- perl538Packages.CryptJWT.devdoc
- perl538Packages.CryptPKCS10
- perl538Packages.CryptPKCS10.devdoc
- perl538Packages.CryptX
- perl538Packages.CryptX.devdoc
- perl538Packages.DataULID
- perl538Packages.DataULID.devdoc
- perl538Packages.FileKDBX
- perl538Packages.FileKDBX.devdoc
- perl538Packages.MailDKIM
- perl538Packages.MailDKIM.devdoc
- perl538Packages.NetSSHPerl
- perl538Packages.NetSSHPerl.devdoc
- perl540Packages.CryptJWT
- perl540Packages.CryptJWT.devdoc
- perl540Packages.CryptPKCS10
- perl540Packages.CryptPKCS10.devdoc
- perl540Packages.CryptX
- perl540Packages.CryptX.devdoc
- perl540Packages.DataULID
- perl540Packages.DataULID.devdoc
- perl540Packages.FileKDBX
- perl540Packages.FileKDBX.devdoc
- perl540Packages.MailDKIM
- perl540Packages.MailDKIM.devdoc
- perl540Packages.NetSSHPerl
- perl540Packages.NetSSHPerl.devdoc
- spamassassin
- spamassassin.devdoc
- sympa

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/417960
base-commit: 667e4270d6ba277f24883f9658f55db860713cc2
