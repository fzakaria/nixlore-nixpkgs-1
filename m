From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rl-2411: `lib` release notes
Date: Thu, 28 Nov 2024 16:26:52 +0000
Message-ID: <359887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359887
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just like [last release](https://github.com/NixOS/nixpkgs/pull/316207) and the [one before](https://github.com/NixOS/nixpkgs/pull/268871), I'm adding release notes for `lib`.

Determined by listing commits since the initial 24.05 release:
```
git log e4df0129a73d91eca342c7313194654196f4c6aa..upstream/release-24.11 --no-merges -- lib
```

## Things done
- [x] Successfully built and checked the result of `nix-build nixos/release.nix -A manualHTML.x86_64-linux`

---

This work is funded by [Tweag](https://tweag.io) and [Antithesis](https://antithesis.com/) :sparkles:

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/359887
base-commit: ada2b1255ee3a4cb7d6a8d8f1753a671caf1151b
