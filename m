From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Nix format check minor fix
Date: Sat, 27 Jul 2024 12:24:40 +0000
Message-ID: <330400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330400
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

- Fixes the workflow reporting the old file location needing to be reformatted when it was moved (e.g. see https://github.com/infinisil/nixpkgs/actions/runs/10123400466/job/27996643633?pr=3), discovered in https://github.com/NixOS/nixpkgs/pull/330066#discussion_r1693687418
- Allows testing the workflow from forks. Limiting it to non-forks seems to be a left-over from https://github.com/NixOS/nixpkgs/pull/94079

Ping @NixOS/nix-formatting @Aleksanaa

## Things done

- [x] Tested successfully: https://github.com/infinisil/nixpkgs/pull/4 ([run](https://github.com/infinisil/nixpkgs/actions/runs/10123472868/job/27996786554?pr=4))
---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/330400
base-commit: 9abd3c724d4fe238d7dc95d74a47a551d7874745
