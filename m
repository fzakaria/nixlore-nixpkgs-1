From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ci: Update pinned Nixpkgs
Date: Thu, 23 Jan 2025 07:58:21 +0000
Message-ID: <376039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376039
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same as https://github.com/NixOS/nixpkgs/pull/363585. This includes https://github.com/NixOS/nixpkgs/commit/170a250e10d47c77eb32ba3f5f8afb79977a272a and https://github.com/NixOS/nixpkgs/commit/dc208d29520965349de61f434cf67719772d80d2, which should allow nixpkgs-review to fetch eval results from GitHub.

Ran `ci/update-pinned-nixpkgs.sh`, which updated it to the version from this nixpkgs-unstable Hydra eval: https://hydra.nixos.org/eval/1811194#tabs-inputs

This should probably be automated using CI. See https://github.com/NixOS/nixpkgs/issues/346453#issuecomment-2608346811

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/376039
base-commit: 344756dea602e06f4238b7fee37041046263a74b
