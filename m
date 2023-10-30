From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] wyoming-openwakeword: 1.5.1 -> 1.8.1
Date: Mon, 30 Oct 2023 17:04:46 +0000
Message-ID: <264404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264404
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
commit e458280606907749759bcb323c09ba652045b3ef (HEAD -> wyoming-openwakeword-1.8.1, mweinelt/wyoming-openwakeword-1.8.1)
Author: Martin Weinelt <hexa@darmstadt.ccc.de>
Date:   Mon Oct 30 17:57:48 2023 +0100

    nixos/wyoming/openwakeword: update for 1.8.1
    
    Remove the deprecated --models option, as models are now discovered
    and loaded dynamically from all configured model dirs at runtime.
    
    Allow setting up custom model directories, so wake words other than the
    built-in ones can be used, e.g. from
    https://github.com/fwartner/home-assistant-wakewords-collection.

commit 48e6ac6d4fccb3dbce456229f78500ffe7e36d4b
Author: Martin Weinelt <hexa@darmstadt.ccc.de>
Date:   Mon Oct 30 17:43:07 2023 +0100

    wyoming-openwakeword: 1.5.1 -> 1.8.1
    
    https://github.com/rhasspy/wyoming-openwakeword/blob/v1.8.1/CHANGELOG.md
```
## Description of changes

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [x] aarch64-linux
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
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/264404
base-commit: 998720bf94bd1a00b628e1a192bbe297adf2f3d6
