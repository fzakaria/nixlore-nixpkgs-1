From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] workflows/eval: fail hard without target run
Date: Sun, 02 Feb 2025 19:19:22 +0000
Message-ID: <378909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378909
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without a target run, we won't get any rebuild labels, rebuild counts or
maintainer pings. This might have been correct before https://github.com/NixOS/nixpkgs/pull/373935, but by
now we run eval on all commits on the target branch, so we should treat
it as a failure if we can't find the run.

As mentioned in https://github.com/NixOS/nixpkgs/issues/355847#issuecomment-2629517606.

Resolves #378595

## Things done

- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/378909
base-commit: dc2bac706ef31986aa26c85f3a40c8c24ce61d68
