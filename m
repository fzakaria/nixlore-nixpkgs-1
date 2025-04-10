From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lib/tests: Fix eval for Nix >= 2.28
Date: Thu, 10 Apr 2025 16:34:37 +0000
Message-ID: <397730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397730
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The componentised build is already in 2.28, not 2.29 as introduced in https://github.com/NixOS/nixpkgs/pull/393509. This was detected after updating the CI Nixpkgs in https://github.com/NixOS/nixpkgs/pull/397453.

Ping @Mic92

Done:
- `nix-instantiate --arg pkgs '(import ./ci/. {}).pkgs' lib/tests/release.nix`

---

This work is funded by [Antithesis](https://antithesis.com/) and [Tweag](https://tweag.io) :sparkles:

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/397730
base-commit: 16fa7bd021d8a411d2b671bfd0e3e86b755938f0
