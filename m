From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lib.fileset.toList: init
Date: Tue, 13 Feb 2024 21:49:36 +0000
Message-ID: <288677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288677
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

This adds `lib.fileset.toList` to turn a fileset into a list of its files as requested in https://github.com/NixOS/nixpkgs/issues/288592. See also [this Discourse thread](https://discourse.nixos.org/t/umport-automatic-import-of-modules/39455/3) for the motivation.

This work is sponsored by [Antithesis](https://antithesis.com/) :sparkles:

## Things done

- [x] Tidy code
- [x] Documentation
  - [x] Mention strictness
- [x] Tests

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/288677
base-commit: 3b418eb47a203323a481cee3e428d8daec9d43df
