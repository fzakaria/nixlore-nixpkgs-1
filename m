From: "Patricol" <Patricol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fix typo that breaks services.nfs.settings
Date: Mon, 16 Sep 2024 03:14:30 +0000
Message-ID: <342200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342200
X-GitHub-Login: Patricol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently will always fail when `services.nfs.server.hostName` is specified alongside `services.nfs.settings`.

## Description of changes

Almost nothing; just use the same `cfg` value we just checked exists; instead of a different one that will never exist.

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/342200
base-commit: b4af5c7b2d92e03521e6e18fde2e1d5e5ad7abb1
