From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] zabbix60: 6.0.26 -> 6.0.36, zabbix64: 6.4.15 -> 6.4.20
Date: Wed, 04 Dec 2024 21:28:27 +0000
Message-ID: <361882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361882
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes CVE-2024-42327 / https://support.zabbix.com/browse/ZBX-25623

Changes 6.0.x:
https://www.zabbix.com/rn/rn6.0.36
https://www.zabbix.com/rn/rn6.0.35
https://www.zabbix.com/rn/rn6.0.34
https://www.zabbix.com/rn/rn6.0.33
https://www.zabbix.com/rn/rn6.0.32
https://www.zabbix.com/rn/rn6.0.31
https://www.zabbix.com/rn/rn6.0.30
https://www.zabbix.com/rn/rn6.0.29
https://www.zabbix.com/rn/rn6.0.28
https://www.zabbix.com/rn/rn6.0.27

Changes 6.4.x:
https://www.zabbix.com/rn/rn6.4.20
https://www.zabbix.com/rn/rn6.4.19
https://www.zabbix.com/rn/rn6.4.18
https://www.zabbix.com/rn/rn6.4.17
https://www.zabbix.com/rn/rn6.4.16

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

Command: `nixpkgs-review pr 361882`

---
### `x86_64-linux`

  :white_check_mark: 16 packages built:

- zabbix.agent
- zabbix.agent2
- zabbix.proxy-mysql
- zabbix.proxy-pgsql
- zabbix.proxy-sqlite
- zabbix.server
- zabbix.server-mysql
- zabbix.web
- zabbix64.agent
- zabbix64.agent2
- zabbix64.proxy-mysql
- zabbix64.proxy-pgsql
- zabbix64.proxy-sqlite
- zabbix64.server
- zabbix64.server-mysql
- zabbix64.web

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/361882
base-commit: 909473552e5256f2e2ae53b8bd57ad27e4d9c0df
