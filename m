From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] workflows/check-nixf-tidy: drop
Date: Fri, 09 May 2025 20:06:04 +0000
Message-ID: <405703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405703
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The workflow has been disabled for 9 months. Except for the Eval workflow, this is the most complex, yet unused, workflow. As discussed in #332695, this needs a proper wrapper first. Chances are high, that once a good CLI tool is available, the workflow would be implemented entirely different: We could easily run it via treefmt as well, so that we get the same results locally as in CI.

Don't get me wrong, I *really* like the idea of that tool and want to see it in CI. But after I spent quite a while going through the workflow file to try to understand what's going on, how to possibly improve it.. before I realized that this workflow has not even been running for 9 months, I think this is actually more of a maintenance burden than anything else right now.

There has been [progress](https://github.com/NixOS/nixpkgs/issues/332695#issuecomment-2567109943) earlier this year, but that tool doesn't seem to be packaged in nixpkgs, yet. Once it is, we can try to integrate it with `treefmt`, similar to how I propose things in #405684.

## Things done

- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/405703
base-commit: aab167a96ac1729a1d4927d5f986930ea9305ba4
