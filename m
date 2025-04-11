From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apparency: 2.0 -> 2.2
Date: Fri, 11 Apr 2025 12:42:52 +0000
Message-ID: <371288.r2760246822@nixpkgs.nixlore.dev>
In-Reply-To: <371288@nixpkgs.nixlore.dev>
References: <371288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371288#pullrequestreview-2760246822
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Patch looks good. I don't have a nix-darwin machine but Github does luckily...

But eval artifacts expired, and local eval doesn't work:
```
HEAD is now at 58f37a38f electron: simplify usage of headers (#385341)
fatal: refusing to merge unrelated histories
https://github.com/NixOS/nixpkgs/pull/371288 failed to build: Failed to merge d3c3ceed3f6104b908325171d27bb613598771c6 into /Users/runner/.cache/nixpkgs-review/pr-371288/nixpkgs. git merge failed with exit code 128
```
Source: [github actions](https://github.com/dtomvan/nixpkgs-review-gha/actions/runs/14403070954/job/40392992455#step:7:104)

`gh pr checkout 371288` *does* work, but again, I can't test the package locally, so no luck there.

Could you try rebasing maybe?
