From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] `lib.path.hasStorePathPrefix`: init
Date: Wed, 13 Dec 2023 03:46:11 +0000
Message-ID: <273883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273883
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

In order to implement https://github.com/NixOS/nixpkgs/issues/269283 I need a path function to detect whether a path is a store path or not. So this PR adds a function to do that:
```nix
lib.path.hasStorePathPrefix /nix/store/nvl9ic0pj1fpyln3zaqrf4cclbqdfn1j-foo
-> true
```

This is followed up by a PR to split the store path from such a path: https://github.com/NixOS/nixpkgs/pull/273884

This work is sponsored by [Antithesis](https://antithesis.com/) :sparkles:

## Things done

- [x] Documentation
- [x] Tidy code
- [x] Tests

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/273883
base-commit: 224b3a5ad9a960e4a6e3cd59233c1616164c5ef5
