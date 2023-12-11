From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shattered-pixel-dungeon: fix crash on startup
Date: Mon, 11 Dec 2023 20:39:09 +0000
Message-ID: <273579.c1850852432@nixpkgs.nixlore.dev>
In-Reply-To: <273579@nixpkgs.nixlore.dev>
References: <273579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273579#issuecomment-1850852432
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-273579-to-release-23.05 origin/release-23.05
cd .worktree/backport-273579-to-release-23.05
git switch --create backport-273579-to-release-23.05
git cherry-pick -x c3d645756f5a7f4d7edd733320c0e286337c38a3
```
