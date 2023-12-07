From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lib.types.boolByOr: init
Date: Thu, 07 Dec 2023 21:11:09 +0000
Message-ID: <272764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272764
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

This type is necessary to have correct merging behavior for `allowUnfreePredicate` and `allowInsecurePredicate`, as discussed in https://github.com/NixOS/nixpkgs/pull/272686#issuecomment-1845898263.

## Things done

- [x] Added tests
- [x] Wrote docs

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/272764
base-commit: be9e2004dc09301cb6a4cb1a90ed8992b8f16e00
