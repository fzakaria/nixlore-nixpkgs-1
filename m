From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] workflows/eval: evaluate all systems to completion on failure
Date: Sat, 21 Dec 2024 13:39:38 +0000
Message-ID: <367108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367108
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failing fast hides system-specific evaluation failures, because all of the currently 4 jobs appear as failed / cancelled.

Example run before this change:
https://github.com/wolfgangwalther/nixpkgs/actions/runs/12445431232

After this change:
https://github.com/wolfgangwalther/nixpkgs/actions/runs/12445515745

Only after this change, I can tell that this failure is darwin-specific.

## Things done

- [x] Tested (see above)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/367108
base-commit: 7e6ea0dbc0c772c6ee9dd9304758b97044eac229
