From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] `lib.path.splitStorePath`: init
Date: Wed, 13 Dec 2023 03:57:15 +0000
Message-ID: <273884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273884
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [!Note]
> This was dependent on https://github.com/NixOS/nixpkgs/pull/273883

## Description of changes

In order to implement https://github.com/NixOS/nixpkgs/issues/269283 I need a function to split a path within a store path into its store path and the subpath. So this PR adds a function to do that:
```nix
splitStorePath /nix/store/nvl9ic0pj1fpyln3zaqrf4cclbqdfn1j-foo/bar/baz
-> {
  storePath = /nix/store/nvl9ic0pj1fpyln3zaqrf4cclbqdfn1j-foo;
  subpath = "./bar/baz";
}
```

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
GitHub: https://github.com/NixOS/nixpkgs/pull/273884
base-commit: 08d6cec730e825d240ddf1df12808f502caf3b87
