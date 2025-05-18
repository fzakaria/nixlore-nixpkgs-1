From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ci/eval: remove left-over stats.json
Date: Sun, 18 May 2025 14:24:05 +0000
Message-ID: <408411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408411
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be a left-over from before the performance comparison was changed to a difference-per-chunk analysis.

It was introduced in #356023, but is imho superseded by #395113. The `stats.json` file is not used and I doubt that anyone is looking at it by downloading the artifacts manually instead of looking at the nice markdown table in the workflow summary.

The same numbers are still available in the intermediate artifacts, just not aggregated across the four systems anymore.

This helps my work on restructuring the combine/comparison steps to squeeze out a bit more performance.

## Things done

- [x] Tested in my fork.
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/408411
base-commit: c19da31cc41faeb7a07e6c8d3c8402847ee0af2f
