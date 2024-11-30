From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] workflows/eval: Clear unnecessary rebuild labels
Date: Sat, 30 Nov 2024 01:52:23 +0000
Message-ID: <360277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360277
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously the labels would never be removed, even if the number of rebuilds changed. Follow-up to https://github.com/NixOS/nixpkgs/pull/359704

## Things done
- [x] Tested: https://github.com/tweag/nixpkgs/pull/105#event-15479849141
---

This work is funded by [Tweag](https://tweag.io) and [Antithesis](https://antithesis.com/) :sparkles:

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/360277
base-commit: 69f2173cf686abe686cb2fa21d3db33e06875d1a
