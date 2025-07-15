From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] .github/PULL_REQUEST_TEMPLATE: split into two sections
Date: Tue, 15 Jul 2025 17:53:42 +0000
Message-ID: <425516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425516
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the current list of requirements ends up being a bit overwhelming to new contributors. This can be alleviated by splitting the "things done" section into:

1. General requirements, for most PRs that add/modify a single package
2. More niche requirements that only apply to more involved changes

This lets contributors know that they should focus on:
- Building the package on their system
- Ensuring the package functions after their changes
- Checking that their PR matches CONTRIBUTING.md

Changes to wording are welcome! I'm sure some things could be phrased better, and I'm fine with some bikeshedding on how to phrase things, if it means we can get this right.

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/425516
base-commit: 1f2e37ed67311abdb07ed389d32d9b48ae6742cf
