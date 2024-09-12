From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] unicodeit: init at 0.7.5
Date: Thu, 12 Sep 2024 12:23:19 +0000
Message-ID: <341370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341370
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

- [x] Packaged `python3.pkgs.unicodeit`
- [x] Patched it (and sent a [PR upstream]) to expose the CLI entrypoint as a regular executable
- [x] Added a `pkgs/by-name` entry for users who just want the CLI

[PR upstream]: https://github.com/svenkreiss/unicodeit/pull/79


## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Wrote and built [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/341370
base-commit: 280db3decab4cbeb22a4599bd472229ab74d25e1
