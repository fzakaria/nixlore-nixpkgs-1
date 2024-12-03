From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rubyPackages.rails-html-sanitizer: 1.6.0 -> 1.6.1
Date: Tue, 03 Dec 2024 18:09:49 +0000
Message-ID: <361503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361503
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes CVE-2024-53985, CVE-2024-53986, CVE-2024-53987, CVE-2024-53988 and CVE-2024-53989. https://discuss.rubyonrails.org/t/rails-html-sanitizer-v1-6-1-addresses-multiple-cves/88092

https://github.com/rails/rails-html-sanitizer/releases/tag/v1.6.1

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
- [25.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 361503`

---
### `x86_64-linux`

  :white_check_mark: 44 packages built:

- rubyPackages.actioncable
- rubyPackages.actionmailbox
- rubyPackages.actionmailer
- rubyPackages.actionpack
- rubyPackages.actiontext
- rubyPackages.actionview
- rubyPackages.activestorage
- rubyPackages.jbuilder
- rubyPackages.rails
- rubyPackages.rails-html-sanitizer
- rubyPackages.railties
- rubyPackages_3_1.actioncable
- rubyPackages_3_1.actionmailbox
- rubyPackages_3_1.actionmailer
- rubyPackages_3_1.actionpack
- rubyPackages_3_1.actiontext
- rubyPackages_3_1.actionview
- rubyPackages_3_1.activestorage
- rubyPackages_3_1.jbuilder
- rubyPackages_3_1.rails
- rubyPackages_3_1.rails-html-sanitizer
- rubyPackages_3_1.railties
- rubyPackages_3_2.actioncable
- rubyPackages_3_2.actionmailbox
- rubyPackages_3_2.actionmailer
- rubyPackages_3_2.actionpack
- rubyPackages_3_2.actiontext
- rubyPackages_3_2.actionview
- rubyPackages_3_2.activestorage
- rubyPackages_3_2.jbuilder
- rubyPackages_3_2.rails
- rubyPackages_3_2.rails-html-sanitizer
- rubyPackages_3_2.railties
- rubyPackages_3_4.actioncable
- rubyPackages_3_4.actionmailbox
- rubyPackages_3_4.actionmailer
- rubyPackages_3_4.actionpack
- rubyPackages_3_4.actiontext
- rubyPackages_3_4.actionview
- rubyPackages_3_4.activestorage
- rubyPackages_3_4.jbuilder
- rubyPackages_3_4.rails
- rubyPackages_3_4.rails-html-sanitizer
- rubyPackages_3_4.railties

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/361503
base-commit: 23ed6b684404dad473181b0a456249e86f1c2756
