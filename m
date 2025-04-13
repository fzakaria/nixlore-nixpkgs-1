From: "Masrkai" <Masrkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Broken workspace lead to close this issue
Date: Sun, 13 Apr 2025 20:52:22 +0000
Message-ID: <398446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398446
X-GitHub-Login: Masrkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add jsql-injection: A Java tool for automatic SQL database injection

This PR adds the jsql-injection package, a popular penetration testing tool used for finding and exploiting SQL injection vulnerabilities in web applications. It's commonly included in security-focused distributions like Kali Linux.

More information: https://github.com/ron190/jsql-injection

I am doing this PR in my free time after reading issue #81418 , as an effort to address the problem.

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [[Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html)](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [x] Tested, as applicable:
  - [ ] [[NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [[nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests)](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - [ ] and/or [[package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - [ ] or, for functions and "core" functionality, tests in [[lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests)](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [[pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - [ ] made sure NixOS tests are [[linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package)](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [[nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [ ] [[25.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md)](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) (or backporting [[24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md)](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) and [[25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md)](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [[CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [[reaction](https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/)] to [[pull requests you find important](https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc)].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/398446
base-commit: fe24d8526fe90e49fd04bd36e18722a1894ea41f
