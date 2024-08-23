From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_movim:_0.26_=E2=86=92_0.27.1?=
Date: Fri, 23 Aug 2024 14:57:40 +0000
Message-ID: <336750.c2307266294@nixpkgs.nixlore.dev>
In-Reply-To: <336750@nixpkgs.nixlore.dev>
References: <336750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336750#issuecomment-2307266294
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-336750-to-release-24.05 origin/release-24.05
cd .worktree/backport-336750-to-release-24.05
git switch --create backport-336750-to-release-24.05
git cherry-pick -x a5b6432dc8ccac8cbc2dbfb0fb3ccb3cce46ff8f
```
