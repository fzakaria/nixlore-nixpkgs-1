From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/zfs: missing tests for `noauto` and `extraPools`
Date: Sat, 14 Dec 2024 19:51:35 +0000
Message-ID: <365237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/365237
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

https://github.com/NixOS/nixpkgs/issues/364995 happened, and we merged a fix in https://github.com/NixOS/nixpkgs/pull/365058, but really we should have some tests to cover this behavior to avoid regressions. Notably there are no tests for `extraPools`.

## Notify maintainers

@amarshall @adamcstephens 

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/365237
