From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] python3Packages.langchain-core: 0.3.31 -> 0.3.35
Date: Sat, 15 Feb 2025 02:37:55 +0000
Message-ID: <382206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382206
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

python3Packages.langchain-openai: 0.3.1 -> 0.3.5
Diff: https://github.com/langchain-ai/langchain/compare/refs/tags/langchain-openai==0.3.1...langchain-openai==0.3.5

Changelog: https://github.com/langchain-ai/langchain/releases/tag/langchain-openai==0.3.5

python3Packages.langchain-chroma: 0.2.0 -> 0.2.2
Diff: https://github.com/langchain-ai/langchain/compare/refs/tags/langchain-chroma==0.2.0...langchain-chroma==0.2.2

Changelog: https://github.com/langchain-ai/langchain/releases/tag/langchain-chroma==0.2.2

python3Packages.langchain-community: 0.3.15 -> 0.3.17
Diff: https://github.com/langchain-ai/langchain/compare/refs/tags/langchain-community==0.3.15...langchain-community==0.3.17

Changelog: https://github.com/langchain-ai/langchain/releases/tag/langchain-community==0.3.17

python3Packages.langchain: 0.3.15 -> 0.3.18
Diff: https://github.com/langchain-ai/langchain/compare/refs/tags/langchain==0.3.15...langchain==0.3.18

Changelog: https://github.com/langchain-ai/langchain/releases/tag/v0.3.18

python3Packages.langchain-text-splitters: 0.3.5 -> 0.3.6
Diff: https://github.com/langchain-ai/langchain/compare/refs/tags/langchain-text-splitters==0.3.5...langchain-text-splitters==0.3.6

Changelog: https://github.com/langchain-ai/langchain/releases/tag/langchain-text-splitters==0.3.6

python3Packages.langchain-core: 0.3.31 -> 0.3.35
Diff: https://github.com/langchain-ai/langchain/compare/refs/tags/langchain-core==0.3.31...langchain-core==0.3.35

Changelog: https://github.com/langchain-ai/langchain/releases/tag/v0.3.35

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
Diff: langchain-ai/langchain@refs/tags/langchain-core==0.3.31...langchain-core==0.3.35

Changelog: https://github.com/langchain-ai/langchain/releases/tag/v0.3.35Diff: langchain-ai/langchain@refs/tags/langchain-core==0.3.31...langchain-core==0.3.35

Changelog: https://github.com/langchain-ai/langchain/releases/tag/v0.3.35

---
GitHub: https://github.com/NixOS/nixpkgs/pull/382206
base-commit: 350c5970da85b883b4b220e8dc9c2b2437b9cc6d
