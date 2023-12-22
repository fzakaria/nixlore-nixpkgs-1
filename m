From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] Lazier license checks
Date: Fri, 22 Dec 2023 19:44:42 +0000
Message-ID: <276120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276120
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

This makes certain top-level attributes evaluate by deferring license checks into `drvPath`/`outPath` using `lib.extendDerivation`:
- androidsdk_9_0
- gams
- neoload
- sc2-headless

## Things done
- [x] Checked that each attribute evaluates with `nix-instantiate --eval -A <attr>`, but fails with `nix-instantiate -A <attr>` (since this evaluates the `outPath`)

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/276120
base-commit: 66bda599f409f9834c6fd6abc602e452a5c16b61
