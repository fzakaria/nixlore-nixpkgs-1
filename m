From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] doc: remove redundant fetchCargoVendor section
Date: Sat, 15 Feb 2025 12:06:20 +0000
Message-ID: <382296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382296
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Follow up to https://github.com/NixOS/nixpkgs/pull/377006

The removed example is effectively identical to the example one paragraph earlier, and discussing cargo `git` dependencies no longer seems necessary unless `importCargoLock` is used.

cc @alyssais @drupol @zowoq

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/382296
base-commit: 1e2268e58c8e74134dde16a45f40e4c32a934cb7
