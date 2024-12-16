From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] [release-24.11] Consistently condition merge-dependent workflows
Date: Mon, 16 Dec 2024 19:45:21 +0000
Message-ID: <365673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365673
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Manual backport of https://github.com/NixOS/nixpkgs/pull/364338

Prevents such failures on release-24.11: https://github.com/NixOS/nixpkgs/actions/runs/12359159471/job/34491259676

Ping @FliegendeWurst @wolfgangwalther

## Things done
- [x] Confirmed that it works fine on master and there's nothing substantially different on release-24.11

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/365673
base-commit: 56c0d09b76608a7fa28127a37d81d9003e46acf6
