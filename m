From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [24.11] rubyPackages.rack: 3.0.10 -> 3.0.18
Date: Sat, 21 Jun 2025 14:39:01 +0000
Message-ID: <418771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418771
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes CVE-2025-46727, CVE-2025-27610, CVE-2025-27111 and CVE-2025-25184.

Changes:
https://github.com/rack/rack/blob/v3.0.18/CHANGELOG.md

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

Command: `nixpkgs-review pr 418771`
Commit: `fb8569cee38ac179a248a1ff4510aff65cc0e5f8`

---
### `x86_64-linux`

  :white_check_mark: 64 packages built:

- rubyPackages.actioncable (rubyPackages_3_3.actioncable)
- rubyPackages.actionmailbox (rubyPackages_3_3.actionmailbox)
- rubyPackages.actionmailer (rubyPackages_3_3.actionmailer)
- rubyPackages.actionpack (rubyPackages_3_3.actionpack)
- rubyPackages.actiontext (rubyPackages_3_3.actiontext)
- rubyPackages.activestorage (rubyPackages_3_3.activestorage)
- rubyPackages.camping (rubyPackages_3_3.camping)
- rubyPackages.rack (rubyPackages_3_3.rack)
- rubyPackages.rack-protection (rubyPackages_3_3.rack-protection)
- rubyPackages.rack-session (rubyPackages_3_3.rack-session)
- rubyPackages.rack-test (rubyPackages_3_3.rack-test)
- rubyPackages.rackup (rubyPackages_3_3.rackup)
- rubyPackages.rails (rubyPackages_3_3.rails)
- rubyPackages.railties (rubyPackages_3_3.railties)
- rubyPackages.redis-rack (rubyPackages_3_3.redis-rack)
- rubyPackages.sinatra (rubyPackages_3_3.sinatra)
- rubyPackages_3_1.actioncable
- rubyPackages_3_1.actionmailbox
- rubyPackages_3_1.actionmailer
- rubyPackages_3_1.actionpack
- rubyPackages_3_1.actiontext
- rubyPackages_3_1.activestorage
- rubyPackages_3_1.camping
- rubyPackages_3_1.rack
- rubyPackages_3_1.rack-protection
- rubyPackages_3_1.rack-session
- rubyPackages_3_1.rack-test
- rubyPackages_3_1.rackup
- rubyPackages_3_1.rails
- rubyPackages_3_1.railties
- rubyPackages_3_1.redis-rack
- rubyPackages_3_1.sinatra
- rubyPackages_3_2.actioncable
- rubyPackages_3_2.actionmailbox
- rubyPackages_3_2.actionmailer
- rubyPackages_3_2.actionpack
- rubyPackages_3_2.actiontext
- rubyPackages_3_2.activestorage
- rubyPackages_3_2.camping
- rubyPackages_3_2.rack
- rubyPackages_3_2.rack-protection
- rubyPackages_3_2.rack-session
- rubyPackages_3_2.rack-test
- rubyPackages_3_2.rackup
- rubyPackages_3_2.rails
- rubyPackages_3_2.railties
- rubyPackages_3_2.redis-rack
- rubyPackages_3_2.sinatra
- rubyPackages_3_4.actioncable
- rubyPackages_3_4.actionmailbox
- rubyPackages_3_4.actionmailer
- rubyPackages_3_4.actionpack
- rubyPackages_3_4.actiontext
- rubyPackages_3_4.activestorage
- rubyPackages_3_4.camping
- rubyPackages_3_4.rack
- rubyPackages_3_4.rack-protection
- rubyPackages_3_4.rack-session
- rubyPackages_3_4.rack-test
- rubyPackages_3_4.rackup
- rubyPackages_3_4.rails
- rubyPackages_3_4.railties
- rubyPackages_3_4.redis-rack
- rubyPackages_3_4.sinatra

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/418771
base-commit: f6936cdf9bef4b55b0e9078ef8eb0f10790d4659
