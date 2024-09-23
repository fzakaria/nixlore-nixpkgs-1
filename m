From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] WIP: xen: wrap the XSA descriptions inside <details>
Date: Mon, 23 Sep 2024 00:37:46 +0000
Message-ID: <343834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343834
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

This will avoid cluttering the `meta.longDescription` further if there are multiple XSAs being applied. (this will be the case when XSA-462 is applied to 4.19, which is already patched against 460 and 461)

## Things done

- [x] No rebuilds.
- [x] Tested the full description as described in the Xen README.md
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/343834
base-commit: 122d20b8ba111b5b6d00e8a90431b4cadce097d6
