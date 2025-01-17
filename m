From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] zenoh*: 1.1.0 -> 1.1.1
Date: Fri, 17 Jan 2025 12:08:22 +0000
Message-ID: <374523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374523
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bugfix update

Note: Zenoh needs to be updated along with all plugins and backends.
Updates of individual packages are not guaranteed to work.

## Things done
[zenoh: 1.1.0 -> 1.1.1](https://github.com/eclipse-zenoh/zenoh/releases/tag/1.1.1)
[zenoh-plugin-mqtt: 1.1.0 -> 1.1.1](https://github.com/eclipse-zenoh/zenoh-plugin-mqtt/releases/tag/1.1.1)
[zenoh-plugin-webserver: 1.1.0 -> 1.1.1](https://github.com/eclipse-zenoh/zenoh-plugin-webserver/releases/tag/1.1.1)
[zenoh-backend-filesystem: 1.1.0 -> 1.1.1](https://github.com/eclipse-zenoh/zenoh-backend-filesystem/releases/tag/1.1.1)
[zenoh-backend-rocksdb: 1.1.0 -> 1.1.1](https://github.com/eclipse-zenoh/zenoh-backend-rocksdb/releases/tag/1.1.1)
[zenoh-backend-influxdb: 1.1.0 -> 1.1.1](https://github.com/eclipse-zenoh/zenoh-backend-influxdb/releases/tag/1.1.1)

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
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [25.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

CC @ck3d
Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/374523
base-commit: 7442b7f8fa6740c98b2a88066b577bebbfbbdb2a
