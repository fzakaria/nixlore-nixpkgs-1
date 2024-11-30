From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Run GitHub Actions on automatic backport PRs
Date: Sat, 30 Nov 2024 00:06:03 +0000
Message-ID: <360260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360260
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GitHub Actions currently don't get triggered for the automated Nixpkgs backports, e.g. see https://github.com/NixOS/nixpkgs/pull/360258. This happens because the PR is created by the default GitHub Actions bot account, which has some built-in infinite recursion prevention measures.

We can fix this by using a separate GitHub App bot account instead. Depends on https://github.com/NixOS/org/issues/38.

## Things done
- [x] Tested: https://github.com/Infinisil-s-Test-Organization/nixpkgs/pull/35#issuecomment-2508743338

---

This work is funded by [Tweag](https://tweag.io) and [Antithesis](https://antithesis.com/) :sparkles:

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/360260
base-commit: 836aba16120bb166626370942efb3fde44d88593
