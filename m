From: "Nindouja" <Nindouja@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] jetbrains.plugins: add several plugins
Date: Fri, 01 Nov 2024 20:33:31 +0000
Message-ID: <352979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352979
X-GitHub-Login: Nindouja
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some plugins I regularly use and would like to see in the repo:
* [nix-lsp](https://plugins.jetbrains.com/plugin/25594-nix-lsp)
* [cognitivecomplexity](https://plugins.jetbrains.com/plugin/12024-cognitivecomplexity)
* [string-manipulation](https://plugins.jetbrains.com/plugin/2162-string-manipulation)
* [mermaid-chart](https://plugins.jetbrains.com/plugin/23043-mermaid-chart)
* [code-complexity](https://plugins.jetbrains.com/plugin/21667-code-complexity)
* [grep-console](https://plugins.jetbrains.com/plugin/7125-grep-console)
* [key-promoter-x](https://plugins.jetbrains.com/plugin/9792-key-promoter-x)
* [rainbow-brackets](https://plugins.jetbrains.com/plugin/10080-rainbow-brackets)
* [rainbow-csv](https://plugins.jetbrains.com/plugin/12896-rainbow-csv)
* [randomness](https://plugins.jetbrains.com/plugin/9836-randomness)
* [gittoolbox](https://plugins.jetbrains.com/plugin/7499-gittoolbox)
* [wakatime](https://plugins.jetbrains.com/plugin/7425-wakatime)
* [extra-ide-tweaks](https://plugins.jetbrains.com/plugin/23927-extra-ide-tweaks)
* [extra-toolwindow-colorful-icons](https://plugins.jetbrains.com/plugin/16604-extra-toolwindow-colorful-icons)
* [extra-icons](https://plugins.jetbrains.com/plugin/11058-extra-icons)
* [extra-tools-pack](https://plugins.jetbrains.com/plugin/24559-extra-tools-pack)
* [mario-progress-bar](https://plugins.jetbrains.com/plugin/14708-mario-progress-bar)

## Things done

- Built on platform(s)
  - [ ] x86_64-linux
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
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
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
GitHub: https://github.com/NixOS/nixpkgs/pull/352979
base-commit: e47c5369ed79c60c933f0a5b177800324536f5a4
