From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/25] python312Packages.zope: update and modernize
Date: Mon, 30 Dec 2024 09:22:40 +0000
Message-ID: <369331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369331
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## updated packages
- python312Packages.zope-configuration: 5.0.1 -> 6.0
Changelog: https://github.com/zopefoundation/zope.configuration/blob/6.0/CHANGES.rst
- python312Packages.zope-i18nmessageid: 6.1.0 -> 7.0
Changelog: https://github.com/zopefoundation/zope.i18nmessageid/blob/7.0/CHANGES.rst
- python312Packages.zope-interface: 6.4.post2 -> 7.2
Changelog: https://github.com/zopefoundation/zope.interface/blob/7.2/CHANGES.rst
- python312Packages.zope-copy: 4.3 -> 5.0
Changelog: https://github.com/zopefoundation/zope.copy/blob/5.0/CHANGES.rst
- python312Packages.zope-event: 4.6 -> 5.0
Changelog: https://github.com/zopefoundation/zope.event/blob/5.0/CHANGES.rst
- python312Packages.zope-proxy: 5.3 -> 6.1
Changelog: https://github.com/zopefoundation/zope.proxy/blob/6.1/CHANGES.rst
- python312Packages.zope-hookable: 6.0 -> 7.0
Changelog: https://github.com/zopefoundation/zope.hookable/blob/7.0/CHANGES.rst
- python312Packages.zope-testrunner: 6.4 -> 6.6.1
Changelog: https://github.com/zopefoundation/zope.testrunner/blob/6.6.1/CHANGES.rst

## new packages
- python312Packages.zope-security: init at 7.3

## refactored packages
- python312Packages.zope-size: refactor
- python312Packages.zope-schema: refactor
- python312Packages.zope-testing: refactor
- python312Packages.zope-location: refactor
- python312Packages.zope-component: refactor
- python312Packages.zope-dottedname: refactor
- python312Packages.zope-deprecation: refactor
- python312Packages.zope-contenttype: refactor
- python312Packages.zope-deferredimport: refactor
- python312Packages.zope-lifecycleevent: refactor
- python312Packages.zope-cachedescriptors: refactor
- python312Packages.zope-filerepresentation: refactor

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [x] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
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
GitHub: https://github.com/NixOS/nixpkgs/pull/369331
base-commit: fd862b370887bee70107f2d132af170aa67b4abe
