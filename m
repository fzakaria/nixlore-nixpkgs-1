From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] testers.testBuildFailure: fix
Date: Tue, 21 Jan 2025 16:39:09 +0000
Message-ID: <375585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375585
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Introduced by cf127c9dc389231b03bae610fec546e2017969ea, which changed default-builder.sh, but forgot to tell testBuildFailure about it.

As reported in https://github.com/NixOS/nixpkgs/pull/357053#issuecomment-2605142607.

## Things done

Both `tests.testers.testBuildFailure` and `tests.stdenv.outputs-no-out` pass now. Also grepped for `default-builder.sh` - nobody else uses it, so this PR should fix the issue for good.

- Built on platform(s)
  - [x] x86_64-linux
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/375585
base-commit: 1cd1cb9db83427de1a1efdb387f886fe274af01c
