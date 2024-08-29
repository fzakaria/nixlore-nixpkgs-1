From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] matterbridge: 1.26.0 -> 1.26.0-unstable-2024-08-27
Date: Thu, 29 Aug 2024 17:21:24 +0000
Message-ID: <338232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338232
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Found this due to the high number of vulnerabilities when [scanning nixpkgs](https://github.com/katexochen/govulncheck-nixpkgs):

https://pkg.go.dev/vuln/GO-2024-3032
https://pkg.go.dev/vuln/GO-2024-3031
https://pkg.go.dev/vuln/GO-2024-3030
https://pkg.go.dev/vuln/GO-2024-3028
https://pkg.go.dev/vuln/GO-2024-3025
https://pkg.go.dev/vuln/GO-2024-3024
https://pkg.go.dev/vuln/GO-2024-3023
https://pkg.go.dev/vuln/GO-2024-3022
https://pkg.go.dev/vuln/GO-2024-3020
https://pkg.go.dev/vuln/GO-2024-2958
https://pkg.go.dev/vuln/GO-2024-2707
https://pkg.go.dev/vuln/GO-2024-2706
https://pkg.go.dev/vuln/GO-2024-2696
https://pkg.go.dev/vuln/GO-2024-2695
https://pkg.go.dev/vuln/GO-2024-2687
https://pkg.go.dev/vuln/GO-2024-2635
https://pkg.go.dev/vuln/GO-2024-2595
https://pkg.go.dev/vuln/GO-2024-2594
https://pkg.go.dev/vuln/GO-2024-2593
https://pkg.go.dev/vuln/GO-2024-2592
https://pkg.go.dev/vuln/GO-2024-2591
https://pkg.go.dev/vuln/GO-2024-2590
https://pkg.go.dev/vuln/GO-2024-2589
https://pkg.go.dev/vuln/GO-2024-2588
https://pkg.go.dev/vuln/GO-2024-2566
https://pkg.go.dev/vuln/GO-2024-2541
https://pkg.go.dev/vuln/GO-2024-2450
https://pkg.go.dev/vuln/GO-2024-2448
https://pkg.go.dev/vuln/GO-2024-2446
https://pkg.go.dev/vuln/GO-2024-2444
https://pkg.go.dev/vuln/GO-2023-2402
https://pkg.go.dev/vuln/GO-2023-2074
https://pkg.go.dev/vuln/GO-2023-1571

There wasn't a release in over a year, but dependencies were recently updated on main.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/338232
base-commit: 04dfd1b4f009eaf0c9753a1267864057800afc92
