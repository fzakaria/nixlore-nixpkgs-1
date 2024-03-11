From: "TheMaxMur" <TheMaxMur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/13] vscode-extensions: add new extensions
Date: Mon, 11 Mar 2024 13:53:07 +0000
Message-ID: <294992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294992
X-GitHub-Login: TheMaxMur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

1. **vscode-extensions.vscjava.vscode-java-pack**: init 0.25.2023121402
2. **vscode-extensions.visualstudioexptteam.vscodeintellicode**: init 1.2.30
3. **vscode-extensions.visualstudioexptteam.intellicode-api-usage-examples**: init 0.2.8
4. **vscode-extensions.ms-vscode.cpptools-extension-pack**: init 1.3.0
5. **vscode-extensions.stylelint.vscode-stylelint**: init 1.3.0
6. **vscode-extensions.reloadedextensions.reloaded-cpp**: init 0.1.9
7. **vscode-extensions.mathiasfrohlich.kotlin**: init 1.7.1
8. **vscode-extensions.hediet.vscode-drawio**: init 1.6.6
9. **vscode-extensions.hars.cppsnippets**: init 0.0.15
10. **vscode-extensions.firsttris.vscode-jest-runner**: init 0.4.72
11. **vscode-extensions.equinusocio.vsc-material-theme-icons**: init 3.5.0
12. **vscode-extensions.cweijan.dbclient-jdbc**: init 1.3.4
13. **vscode-extensions.13xforever.language-x86-64-assembly**: init 3.1.4

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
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
- [24.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) (or backporting [23.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md) and [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/294992
base-commit: bc3604ee35c8a7be4e219174411d1418d3787804
