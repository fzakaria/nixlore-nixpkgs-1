From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tandoor-recipes: fix build, 1.5.19 -> 1.5.25, add jvanbruegge as maintainer
Date: Sun, 12 Jan 2025 07:41:46 +0000
Message-ID: <369173.c2585624931@nixpkgs.nixlore.dev>
In-Reply-To: <369173@nixpkgs.nixlore.dev>
References: <369173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369173#issuecomment-2585624931
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-369173-to-release-24.11 origin/release-24.11
cd .worktree/backport-369173-to-release-24.11
git switch --create backport-369173-to-release-24.11
git cherry-pick -x 5037a45d4113d8b8022a1f85e3bb75243efe1a64 afc8eddc2547a9a5525421e37a814b83cac33b2d 2a9a4592271769749c0da32819a6f757e2f821eb b36c4cd2261db2e718c988e8a3a41cc96ad8b2c8
```
