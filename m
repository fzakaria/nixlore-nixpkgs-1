From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] python3Packages.langchain*: Add providers for deepseek, anthropic, perplexity, xai, mistralai, and fireworks-ai
Date: Wed, 30 Apr 2025 18:36:20 +0000
Message-ID: <403123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403123
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added multiple providers to Langchain:
* python3Packages.langchain-deepseek: init at 0.1.3
  * homepage: https://github.com/langchain-ai/langchain/tree/master/libs/partners/deepseek
  * changelog: https://github.com/langchain-ai/langchain/releases/tag/langchain-deepseek%3D%3D0.1.3
* python3Packages.langchain-anthropic: init at 0.3.12
  * homepage: https://github.com/langchain-ai/langchain/tree/master/libs/partners/anthropic
  * changelog: https://github.com/langchain-ai/langchain/releases/tag/langchain-anthropic%3D%3D0.3.12
* python3Packages.langchain-perplexity: init at 0.1.1
  * homepage: https://github.com/langchain-ai/langchain/tree/master/libs/partners/perplexity
  * changelog: https://github.com/langchain-ai/langchain/releases/tag/langchain-perplexity%3D%3D0.1.1
* python3Packages.langchain-xai: init at 0.2.3
  * homepage: https://github.com/langchain-ai/langchain/tree/master/libs/partners/xai
  * changelog: https://github.com/langchain-ai/langchain/releases/tag/langchain-xai%3D%3D0.2.3
* python3Packages.langchain-mistralai: init at 0.2.10
  * homepage: https://github.com/langchain-ai/langchain/tree/master/libs/partners/mistralai
  * changelog: https://github.com/langchain-ai/langchain/releases/tag/langchain-mistralai%3D%3D0.2.10
* python3Packages.langchain-fireworks: init at 0.3.0
  * homepage: https://github.com/langchain-ai/langchain/tree/master/libs/partners/fireworks
  * changelog: https://github.com/langchain-ai/langchain/releases/tag/langchain-fireworks%3D%3D0.3.0
* Add above to the bulk update script that runs when langchain-core is updated.

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [x] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [x] Tested, as applicable:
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
GitHub: https://github.com/NixOS/nixpkgs/pull/403123
base-commit: 547c144d7d62d4bda771cc74d7c057dbb3de0226
