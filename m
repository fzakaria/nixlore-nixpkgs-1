From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] workflows/check-format: run on all files
Date: Tue, 13 May 2025 06:33:01 +0000
Message-ID: <406680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406680
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was run on .nix files only, but we recently added keep-sorted, editorconfig-checker and actionlint to treefmt, so CI needs to check all files instead.

Also fixes two warnings that actionlint currently reports after #406266. Resolves https://github.com/NixOS/nixpkgs/pull/406266#discussion_r2085900167.

## Things done

- [x] Tested `nix-build ci -A fmt.check` locally - passed silently before, failed after first commit, then passed again after the last.
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/406680
base-commit: 3bd5f3c4db7f773b9a6ad708f8fd025ec1058faf
