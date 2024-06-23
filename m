From: "npulidomateo" <npulidomateo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] typora: 1.8.10 -> 1.9.3
Date: Sun, 23 Jun 2024 18:40:35 +0000
Message-ID: <322018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322018
X-GitHub-Login: npulidomateo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Update from version 1.8.10 to 1.9.3

As described in the [releases page](https://typora.io/releases/all):

### New

* Support gitlab style math code block.
* Upgrade mermaid 10.9.1, Block Diagrams are now supported.

### Improvements

* Follow CommonMark rule to handle whitespace inside code.
* Improve scroll performance, improve performance on macOS 14.
* Shorten file path in open recent menu.
* “Inspect Element” on macOS moved from context menu to Sfarai Develop menu.
* New file on file tree no longer need confirm after input its filename.
* Add structured text code syntax highlight.
* Chapter levels can be configured for ePub export.
* Update languages in Polish, Traditional Chinese, Slovenian, Czech and Norwegian Nynorsk.

### Fix

* Fix Javascript XSS on mermaid and math.
* Fix anchor id when export.
* Fix bookmark for exported PDF cannot be shown in Adobe Reader.
* Fix some remote images cannot be loaded on macOS.
* Fix “&” not displayed for file path contains “&” In “recent files” menu on Windows / Linux.
* Fix “$” in code language name leads to a wrong string.
* Other bug fix.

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
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) (or backporting [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) and [24.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- typora

---
GitHub: https://github.com/NixOS/nixpkgs/pull/322018
base-commit: e0ba5d6aaf27ed0deb1ad168bd151a6fd23634f1
