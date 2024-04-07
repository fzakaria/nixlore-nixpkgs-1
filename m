From: "9999years" <9999years@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] git-gr: 1.2.1 -> 1.4.1
Date: Sun, 07 Apr 2024 02:58:06 +0000
Message-ID: <302254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302254
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

https://github.com/9999years/git-gr/releases/tag/v1.2.2
- Use remote push URLs in https://github.com/9999years/git-gr/pull/40
- Attempt to parse any SSH remotes in https://github.com/9999years/git-gr/pull/41

https://github.com/9999years/git-gr/releases/tag/v1.3.0
- Add `git gr query --mine` and `--needs-review` in https://github.com/9999years/git-gr/pull/43
- Don't fill terminal width with tables in https://github.com/9999years/git-gr/pull/46

https://github.com/9999years/git-gr/releases/tag/v1.4.0
- Caching for API responses in https://github.com/9999years/git-gr/pull/52
- Don't restack abandoned or merged changes in https://github.com/9999years/git-gr/pull/55
- Fix serde error in `git gr query` in https://github.com/9999years/git-gr/pull/53

https://github.com/9999years/git-gr/releases/tag/v1.4.1
- Use rebase when restacking in https://github.com/9999years/git-gr/pull/58
- Cope with completed restack step in https://github.com/9999years/git-gr/pull/59
- Fix "The system's UTC offset could not be determined" in https://github.com/9999years/git-gr/pull/61
- Restore previously checked out commit after restack by @9999years in https://github.com/9999years/git-gr/pull/57

## Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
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
GitHub: https://github.com/NixOS/nixpkgs/pull/302254
base-commit: e7e9d851d56319b600bbcd587eeadd78ffa662cb
