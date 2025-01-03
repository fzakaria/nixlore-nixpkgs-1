From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] workflows/eval: fix maintainer requests
Date: Fri, 03 Jan 2025 02:30:39 +0000
Message-ID: <370456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370456
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes the problems after https://github.com/NixOS/nixpkgs/pull/366046, including:
- Avoiding requests from PR authors (therefore superseding https://github.com/NixOS/nixpkgs/pull/370186)
- Avoiding requests from people that aren't repo collaborators (which happens if you didn't accept the automated maintainer team invite)
- Avoiding requests from people that already left a review

This reuses part of a script that deals with requests from code owners introduced in https://github.com/NixOS/nixpkgs/pull/336261

Best reviewed commit-by-commit

## Things done
- [x] Tested codeowner reviews: https://github.com/Infinisil-s-Test-Organization/nixpkgs/pull/39#issuecomment-2568634578
- [x] Tested maintainer reviews: https://github.com/Infinisil-s-Test-Organization/nixpkgs/pull/38#issuecomment-2568637395
- [x] Tested that org membership is not enough to be requested as reviewer: https://github.com/Infinisil-s-Test-Organization/nixpkgs/pull/40#issuecomment-2568654606

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/370456
base-commit: 0ac1641b1ec3c009c8942ede0e30a21e91b1f726
