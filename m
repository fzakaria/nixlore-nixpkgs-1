From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Fix codeowners backport
Date: Sat, 26 Oct 2024 15:45:13 +0000
Message-ID: <351472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351472
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since https://github.com/NixOS/nixpkgs/pull/348642, all release-24.05 PRs are failing due to

```
    [err] line 370: "pkgs/os-specific/linux/lxc/" does not match any files in repository
```

Because the file was removed since 7e73ead5d0ab1fce66c3122c5e8b9c5bc5bb608a

This fixes that!

Ping @philiptaron 

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/351472
base-commit: d89c30c07c7c3f039d24f286f5d4e72c5b6c1633
