From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bruno: patch out giflib dependency, format
Date: Sun, 11 Aug 2024 21:00:13 +0000
Message-ID: <319759.c2282888058@nixpkgs.nixlore.dev>
In-Reply-To: <319759@nixpkgs.nixlore.dev>
References: <319759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319759#issuecomment-2282888058
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-319759-to-release-24.05 origin/release-24.05
cd .worktree/backport-319759-to-release-24.05
git switch --create backport-319759-to-release-24.05
git cherry-pick -x b7defa338dd35d4a93e9efc7cda4f1ae1026b906 15f77eef991eb872a8480346f3e010b7fac6a07f
```
