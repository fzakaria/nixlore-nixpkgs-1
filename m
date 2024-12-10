From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] [release-24.05] Update pinned nixpkgs version
Date: Tue, 10 Dec 2024 18:23:26 +0000
Message-ID: <364004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364004
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is necessary for https://github.com/NixOS/nixpkgs/pull/327796, the backport of https://github.com/NixOS/nixpkgs/pull/322537, to work, because:
- The 24.05 branch enforces (some) Nix files to be formatted with the nixfmt-rfc-style version from the CI-pinned Nixpkgs version.
- In order for automated backports to 24.05 to succeed after the reformat, we need to use the same formatter version on all the branches, otherwise you get conflicts due to different formattings.

So this backports all the commits that updated the CI version on master and 24.11: #336555 #361165 #363585

Ping @NixOS/nix-formatting 

---

This work is funded by [Tweag](https://tweag.io) and [Antithesis](https://antithesis.com/) :sparkles:

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/364004
base-commit: dc1b417a54f556b082833610ef9c67b2ff441dda
