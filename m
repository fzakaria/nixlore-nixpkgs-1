From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ceph.tests: Fix maintainer eval
Date: Sat, 31 Aug 2024 13:21:31 +0000
Message-ID: <338619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338619
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

In https://github.com/NixOS/nixpkgs/pull/335684#issuecomment-2322864461 I added @benaryorg as maintainer (thanks for the contributed VM test!) without being in the maintainer list (I didn't notice that).

Removing until added to fix the eval.

## Things done

- [x] Eval-only change
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/338619
base-commit: 7ce5b89195c97b69e1cced9b2a1f1f5cd3115b9b
