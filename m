From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] factorio: fix `updateScript` definition
Date: Wed, 20 Nov 2024 22:26:07 +0000
Message-ID: <357689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357689
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated `factorio.passthru.updateScript` following 44754ac517ceecf2a8b95318c45e28192e813a8b.

With this fix, @r-ryantm should be able to automatically keep (all versions and variants of) factorio up-to-date.

## Things done

- [x] Tested derivation outputs were not changed
- [x] `nix-update -u factorio`
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/357689
base-commit: f959feb88a61d5988053fdb04502da5f924155fd
