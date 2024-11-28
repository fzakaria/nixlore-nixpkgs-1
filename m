From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rl-2411: Match to master branch
Date: Thu, 28 Nov 2024 20:23:15 +0000
Message-ID: <359949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359949
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Other than https://github.com/NixOS/nixpkgs/pull/359942 and https://github.com/NixOS/nixpkgs/pull/359946, this is the only difference between the file on master vs release-24.11

Doing this allows backporting restructuring of this document on master without having to resolve merge conflicts. Not sure if the release editors plan to do any restructuring of release notes though :)

Found using
```
git diff upstream/master upstream/release-24.11 -- nixos/doc/manual/release-notes/rl-2411.section.md
```

Ping @getchoo @GetPsyched 

---

This work is funded by [Tweag](https://tweag.io) and [Antithesis](https://antithesis.com/) :sparkles:

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/359949
base-commit: c71ad5c34d51dcbda4c15f44ea4e4aa6bb6ac1e9
