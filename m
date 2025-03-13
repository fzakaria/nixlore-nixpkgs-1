From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ci: Update pinned Nixpkgs
Date: Thu, 13 Mar 2025 20:18:22 +0000
Message-ID: <389635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389635
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same as https://github.com/NixOS/nixpkgs/pull/363585, but now including the nixfmt update from https://github.com/NixOS/nixpkgs/pull/387047. Needed for https://github.com/NixOS/nixpkgs/pull/380990 to use the latest nixfmt version.

Ran `ci/update-pinned-nixpkgs.sh`, which updated it to the version from this nixpkgs-unstable Hydra eval: https://hydra.nixos.org/eval/1813168#tabs-inputs

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/389635
base-commit: 618b7de6dd72a9f792f2513e692048fb677aa477
