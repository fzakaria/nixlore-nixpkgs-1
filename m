From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] tests.nixpkgs-check-by-name: Fix ratchet checks in certain cases
Date: Mon, 22 Jan 2024 22:24:36 +0000
Message-ID: <283017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283017
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

This fixes an odd problem where changing an attribute to use e.g. `callPackage` suddenly requires moving it to `pkgs/by-name`, when that shouldn't have been required.

See https://github.com/NixOS/nixpkgs/pull/282448 and the CI run: https://github.com/NixOS/nixpkgs/actions/runs/7618046790/job/20748392177

Ping @hzeller

This work is sponsored by [Antithesis](https://antithesis.com/) and [Tweag](https://www.tweag.io/) :sparkles:

## Things done

- [x] Added test cases for the new behavior
- [x] Tidy code

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/283017
base-commit: 0d308a02a6a38e40ed7921b171babeaa285ad3e3
