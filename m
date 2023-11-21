From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] nixos/systemd: Refactor & link manpages in option descriptions
Date: Tue, 21 Nov 2023 16:51:35 +0000
Message-ID: <268997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268997
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

In the `systemd` NixOS module:
- refactor option definitions, removing repeated `config.systemd` and `lib.mdDoc` no-op ;
- add links to the relevant manpages in options descriptions ;
- refactor `config.systemd.package` with `mkPackageOption` ;
- simplify all uses to `config.systemd.` into `cfg.`.


## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
- Tested, as applicable:
  - [x] `nixosTests.systemd` (pending)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).


### Priorities

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/268997
base-commit: e6fc0a2e3a969cbeb3eedde42d8453536fb62f74
