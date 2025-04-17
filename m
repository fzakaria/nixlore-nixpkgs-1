From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] mysql80: 8.0.41 -> 8.0.42, mysql84: 8.4.4 -> 8.4.5
Date: Thu, 17 Apr 2025 21:02:59 +0000
Message-ID: <399588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399588
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes:
* CVE-2025-21577
* CVE-2025-30682
* CVE-2025-30687
* CVE-2025-30688
* CVE-2025-21574
* CVE-2025-21575
* CVE-2025-30722
* CVE-2025-30693
* CVE-2025-30695
* CVE-2025-30715
* CVE-2025-21583
* CVE-2025-21584
* CVE-2025-21580
* CVE-2025-21581
* CVE-2025-21585
* CVE-2025-30689
* CVE-2025-21579
* CVE-2025-30696
* CVE-2025-30705
* CVE-2025-30683
* CVE-2025-30684
* CVE-2025-30685
* CVE-2025-30699
* CVE-2025-30704
* CVE-2025-30703
* CVE-2025-30681
* CVE-2025-21588

https://dev.mysql.com/doc/relnotes/mysql/8.0/en/news-8-0-42.html
https://dev.mysql.com/doc/relnotes/mysql/8.4/en/news-8-4-5.html

https://www.oracle.com/security-alerts/cpuapr2025.html#AppendixMSQL

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [x] Tested, as applicable:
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

Command: `nixpkgs-review pr 399588`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- vep

  :white_check_mark: 45 packages built:

- exim
- libmysqlconnectorcpp
- longview
- mylvmbackup
- mysql-workbench
- mysql80
- mysql80.static
- mysql84
- mysql84.static
- opendmarc
- opendmarc.bin
- opendmarc.dev
- opendmarc.doc
- percona-toolkit
- percona-xtrabackup (percona-xtrabackup_8_4)
- percona-xtrabackup_8_0
- perl538Packages.DBDmysql
- perl538Packages.DBDmysql.devdoc
- perl538Packages.MinionBackendmysql
- perl538Packages.MinionBackendmysql.devdoc
- perl538Packages.Mojomysql
- perl538Packages.Mojomysql.devdoc
- perl538Packages.PerconaToolkit
- perl538Packages.Testmysqld
- perl538Packages.Testmysqld.devdoc
- perl538Packages.maatkit
- perl540Packages.DBDmysql
- perl540Packages.DBDmysql.devdoc
- perl540Packages.MinionBackendmysql
- perl540Packages.MinionBackendmysql.devdoc
- perl540Packages.Mojomysql
- perl540Packages.Mojomysql.devdoc
- perl540Packages.PerconaToolkit
- perl540Packages.Testmysqld
- perl540Packages.Testmysqld.devdoc
- perl540Packages.maatkit
- python312Packages.mysql-connector
- python312Packages.mysql-connector.dist
- python313Packages.mysql-connector
- python313Packages.mysql-connector.dist
- sqitchMysql
- sqlite3-to-mysql
- sqlite3-to-mysql.dist
- sympa
- zoneminder

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/399588
base-commit: cebdae7067da2727107de16c56d7ed4077b844a4
