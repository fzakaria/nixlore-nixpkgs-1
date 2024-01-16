From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] tests.nixpkgs-check-by-name: Minor improvements
Date: Tue, 16 Jan 2024 21:14:19 +0000
Message-ID: <281399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281399
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Does two minor improvements to `nixpkgs-check-by-name`:
- Uses file sets to filter the source for the Nix build, avoiding unnecessary rebuilds when e.g. the `default.nix` file changes
- Use `NIX_PATH` to pass all extra test files, making the Rust code smaller and allowing the Nixpkgs tests to be evaluated with e.g. bare `nix-instantiate --eval` within the `nix-shell`.

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/281399
base-commit: a48d8eafc6bc99800f0599027f0d3b12e3d41e34
