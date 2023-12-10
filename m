From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Revert recent unprompted additions of GitHub accounts to the maintainer listing
Date: Sun, 10 Dec 2023 12:03:54 +0000
Message-ID: <273332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273332
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Reverts the GitHub account additions from https://github.com/NixOS/nixpkgs/pull/272199. GitHub names/ids are not mandatory for now, so this wasn't necessary. See also https://github.com/NixOS/nixpkgs/pull/273220 and https://github.com/NixOS/nixpkgs/pull/273146.

Furthermore these users have not consented to their account information being added to the listing. While we can't reasonably change the git history, we can revert the change so it won't be included in future revisions.

## Things done

- [x] Ran the tests with `nix-build lib/tests/maintainers.nix`

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/273332
base-commit: b2f4b4b97cc79dea83c9f6772ab1eff4470b9e4d
