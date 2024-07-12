From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Enforce nixfmt on new files and changed files that were already formatted
Date: Fri, 12 Jul 2024 00:22:11 +0000
Message-ID: <326407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326407
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

This is a big step towards full implementation of NixOS/rfcs#166, see also https://github.com/NixOS/nixfmt/issues/153. This is split off from https://github.com/NixOS/nixpkgs/pull/322537 (the first big treewide reformatting), because there's no need to have it be in the same PR. This PR should be reviewed/merged by the @NixOS/nix-formatting team.

This PR makes the Nix format workflow check _all_ new files and changed files (that were already formatted) to be formatted.

## Things done
- [x] Check that it works: https://github.com/tweag/nixpkgs/pull/95
- [ ] Optionally have a pre-commit/push hook, see https://github.com/NixOS/nixfmt/issues/221
- [x] Make a Discourse post announcing this: https://discourse.nixos.org/t/enforcing-nix-formatting-in-nixpkgs/49506

---

This work is sponsored by [Antithesis](https://antithesis.com/) :sparkles:

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/326407
base-commit: 4b118df632e659fe4293a760f52dd777c475f3db
