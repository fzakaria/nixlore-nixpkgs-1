From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pkgs/by-name: recommendations for multi-versioned packages
Date: Thu, 29 Feb 2024 02:25:06 +0000
Message-ID: <292214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292214
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Over the past weeks, we've seen one oversight with the new enforcement of `pkgs/by-name` for new packages.

This documents the problem and the recommendation for resolving it.

Here's some PRs that could've benefited from this:
- https://github.com/NixOS/nixpkgs/pull/291951#discussion_r1506857429
- https://github.com/NixOS/nixpkgs/pull/287918#issuecomment-1939243084
- https://github.com/NixOS/nixpkgs/pull/262276#issuecomment-1949922134
- https://github.com/NixOS/nixpkgs/pull/289690
- https://github.com/NixOS/nixpkgs/pull/285922#issuecomment-1925940231
- https://github.com/NixOS/nixpkgs/pull/285888#issuecomment-1924760282
- https://github.com/NixOS/nixpkgs/pull/285681#issuecomment-1922860408
- https://github.com/NixOS/nixpkgs/pull/291339

In the future, the error message should also link to this documentation

Ping @AndersonTorres @afh 

This work is sponsored by [Antithesis](https://antithesis.com/) :sparkles:

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/292214
base-commit: 7767a0f22d7d91c2433736d34eb64c9712e9e4f0
