From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [release-24.05] lib/tests: Fix after treewide reformat
Date: Thu, 12 Dec 2024 11:17:27 +0000
Message-ID: <364553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364553
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test checks against line numbers, which changed with https://github.com/NixOS/nixpkgs/pull/327796.

This is effectively a partial backport of https://github.com/NixOS/nixpkgs/pull/326430.

Ping @vcunat 

## Things done
- [x] Ran `nix-build -A lib/tests/release.nix` successfully on `x86_64-linux`

---

This work is funded by [Tweag](https://tweag.io) and [Antithesis](https://antithesis.com/) :sparkles:

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/364553
base-commit: 4462dc2332f2f37d608b4e8def1577734e016d17
