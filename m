From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] workflows/check: run "checks" in one workflow
Date: Fri, 13 Jun 2025 07:26:42 +0000
Message-ID: <416369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416369
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This introduces "check" as another category of jobs suitable for the "Require status checks to pass" feature.

Checks as a category would include everything that is done before even looking at the code: Right branch? Commit messages? Cherry-picked correctly?

(commit messages are not checked, yet)

Split off from #415006 to make review and merge in steps possible. See that PR for rationale.

## Things done

- [x] Tested in my fork via #415006.
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md), [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md), [maintainers/README.md](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md) and other contributing documentation in corresponding paths.

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/416369
base-commit: c7d85b506e0e62083fb3db8f9775a8b582f468ec
