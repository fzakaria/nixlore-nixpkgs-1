From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] ci/check-cherry-picks: add staging-next as pickable branches
Date: Fri, 30 May 2025 11:08:48 +0000
Message-ID: <412306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412306
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The first commit fixes the accidental removal of `staging` as a valid pickable branch, which I introduced in ea636d1728f25328511401c4919eec96e7426de0 as a left-over from testing. I already had this as part of https://github.com/NixOS/nixpkgs/pull/412068, but I'd like to accelerate the merge of that fix.

The second commit adds `staging-next`, because.. why not? It is a valid source, even though it might not be needed often in practice, because things will be merged into staging already (the same actually applies to master in a way).

Addresses https://github.com/NixOS/nixpkgs/pull/412295#issuecomment-2922016699.

## Things done

- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/412306
base-commit: 8ca7ec685bbee55d6dcb326abe23945c0806c39e
