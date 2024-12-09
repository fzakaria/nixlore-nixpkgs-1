From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ci: Update pinned Nixpkgs
Date: Mon, 09 Dec 2024 13:55:24 +0000
Message-ID: <363585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363585
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same as https://github.com/NixOS/nixpkgs/pull/361165, but now including the nixfmt update from https://github.com/NixOS/nixpkgs/pull/361875. Needed for https://github.com/NixOS/nixpkgs/pull/322537 to use the latest nixfmt version.

Ran `ci/update-pinned-nixpkgs.sh`, which updated it to the version from this nixpkgs-unstable Hydra eval: https://hydra.nixos.org/eval/1810299#tabs-inputs

Ping @NixOS/nix-formatting 

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/363585
base-commit: aa12cad9e92d6c5d64a944ad512913c7b5d83168
