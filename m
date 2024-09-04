From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] simple-dlna-browser: remove loveisgrief from maintainers
Date: Wed, 04 Sep 2024 00:40:13 +0000
Message-ID: <339372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339372
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

LoveIsGrief (now a `ghost` user) has requested to be removed from Nixpkgs. This trivial PR only drops them from the only package they were maintaining, and does not remove their maintainer entry in `maintainer-list.nix`. (It's possible that a tree-wide or staging change is still listing them as a maintainer, so keeping the entry prevents spurious build failures. Let me know if we should remove it anyway)

Fixes #339089.

## Things done

- No rebuilds.
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/339372
base-commit: af18f598845f59e51d5d979bc6d682b4e5bfc48f
