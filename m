From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "labels: fix backport labels for CI workflows"
Date: Mon, 05 May 2025 15:20:00 +0000
Message-ID: <404399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404399
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 54331e1101775c0e8c0cdc642016ec1a79935cbb.

That didn't work, the labels job is failing with this now:
```
Error: YAMLException: duplicated mapping key (32:1)

 29 |         - .github/workflows/*
 30 |         - ci/**/*.*
 31 | 
 32 | "backport release-24.11":
------^
 33 |   - all:
 34 |     - head-branch:
Error: duplicated mapping key (32:1)

 29 |         - .github/workflows/*
 30 |         - ci/**/*.*
 31 | 
 32 | "backport release-24.11":
------^
 33 |   - all:
 34 |     - head-branch:
```
## Things done

- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/404399
base-commit: 4ed55aef2742e31d78fa35dbc74e2d83737487b5
