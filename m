From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] saxon-he: 11.5 -> 12.4
Date: Sat, 17 Feb 2024 08:34:01 +0000
Message-ID: <289490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289490
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Updates to the latest release of SaxonJ-HE.

Adds `saxon_11-he` and `saxon_12-he` attributes for specific versions, and sets `saxon-he = saxon_12-he`.

Adds an `updateScript` for the latest versions of Saxon-HE.

cc @avi-jois

## Things done

- [x] Built on platform: `x86_64-linux`
- [x] Tested compilation of all packages that depend on this change - no reverse dependencies
- [x] Tested basic functionality of  `./result/bin/saxon-he`.
- [x] [24.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) (or backporting [23.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md) and [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) Release notes) N/A
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/289490
base-commit: 22eac167a6036ee659b069482250f7bbe48af7d3
