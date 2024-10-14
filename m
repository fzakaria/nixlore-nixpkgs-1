From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/18] [release-24.05] Mass pings be gone
Date: Mon, 14 Oct 2024 23:15:55 +0000
Message-ID: <348642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348642
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a backport of the following PRs:
- https://github.com/NixOS/nixpkgs/pull/330823 (makes the next PR easier)
- https://github.com/NixOS/nixpkgs/pull/336261
- https://github.com/NixOS/nixpkgs/pull/347348
- https://github.com/NixOS/nixpkgs/pull/347538
- https://github.com/NixOS/nixpkgs/pull/347592
- https://github.com/NixOS/nixpkgs/pull/347610
- https://github.com/NixOS/nixpkgs/pull/347789
- https://github.com/NixOS/nixpkgs/pull/347831
- https://github.com/NixOS/nixpkgs/pull/348004
- https://github.com/NixOS/nixpkgs/pull/348030

This ensures that we also don't get mass pings when `release-24.05` was chosen for a PR that should go to master, like https://github.com/NixOS/nixpkgs/pull/348605.

Ping @emilazy @philiptaron 

### Things done

- [x] Tested that it requests reviews from owners: https://github.com/Infinisil-s-Test-Organization/nixpkgs/pull/29

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/348642
base-commit: 8eec6bbcf05c919b19ce8dfb3f96cc4585d30cce
