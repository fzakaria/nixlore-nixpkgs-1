From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] ci/eval: cleanups, make slightly faster
Date: Thu, 22 May 2025 19:58:54 +0000
Message-ID: <409873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409873
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While working on some bigger changes for the eval workflow, I came across some possible small improvements that make the code better to maintain / extend and save 8s, which were spent for plain text parsing with jq.

The process job is expected to fail in this PR, because the storage layout of the `intermediate-*` artifacts has been changed. Thus, this will only start passing when it compares against an updated target branch.

## Things done

- [x] Tested in my fork.
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/409873
base-commit: 202e21508103c69a8cc488484e0b9843e800922f
