From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] chromedriver,chromium: 125.0.6422.141 -> 126.0.6478.55, rebase patches, extend tarball exclude
Date: Wed, 12 Jun 2024 21:36:21 +0000
Message-ID: <319193.c2163943297@nixpkgs.nixlore.dev>
In-Reply-To: <319193@nixpkgs.nixlore.dev>
References: <319193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319193#issuecomment-2163943297
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-319193-to-release-23.11 origin/release-23.11
cd .worktree/backport-319193-to-release-23.11
git switch --create backport-319193-to-release-23.11
git cherry-pick -x 7daf0986f20b4cea8bcfe2c265189f93df7107a8 bda04d27a0c0a482d3506d74f367f96155392e66 7f36179f17f5893535a055d1246714b86790baf7 4942c64484400fe046785efe3b95cc45c2c8fb41
```
