From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Documentation: `makeScopeWithSplicing`, `generateSplicesForMkScope`
Date: Thu, 07 Nov 2024 10:33:41 +0000
Message-ID: <354198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354198
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Problem

`makeScopeWithSplicing` is undocumented, yet it is important for creating in-tree and out-of-tree package sets that support cross compilation, when the package set contains compilable code that runs during the build of at least some packages.
Users should be able to do this the same way out-of-tree as Nixpkgs does it in-tree, and they need this function for it.

## Proposal

- [ ] document `lib.makeScopeWithSplicing'`
- [ ] document derived functions:
  - [ ] document `lib.makeScopeWithSplicing`
  - [ ] document `pkgs.makeScopeWithSplicing'`
  - [ ] document `pkgs.makeScopeWithSplicing`
- [ ] document `pkgs.generateSplicesForMkScope`

They're often used together, so cross-reference them, but `generateSplicesForMkScope` isn't the only option.

## Checklist

- [x] checked [latest Nixpkgs manual] \([source][nixpkgs-source]) and [latest NixOS manual] \([source][nixos-source])
  - has a header, but no content https://nixos.org/manual/nixpkgs/unstable/#function-library-lib.customisation.makeScopeWithSplicing
- [x] checked [open documentation issues] for possible duplicates
- [x] checked [open documentation pull requests] for possible solutions

[latest Nixpkgs manual]: https://nixos.org/manual/nixpkgs/unstable/
[latest NixOS manual]: https://nixos.org/manual/nixos/unstable/
[nixpkgs-source]: https://github.com/NixOS/nixpkgs/tree/master/doc
[nixos-source]: https://github.com/NixOS/nixpkgs/tree/master/nixos/doc/manual
[open documentation issues]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+label%3A%229.needs%3A+documentation%22
[open documentation pull requests]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+is%3Apr+label%3A%228.has%3A+documentation%22%2C%226.topic%3A+documentation%22

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/354198
