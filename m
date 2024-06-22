From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] netbsd: A few small cleanups
Date: Sat, 22 Jun 2024 20:48:14 +0000
Message-ID: <321622.c2184185609@nixpkgs.nixlore.dev>
In-Reply-To: <321622@nixpkgs.nixlore.dev>
References: <321622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321622#issuecomment-2184185609
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-321622-to-release-24.05 origin/release-24.05
cd .worktree/backport-321622-to-release-24.05
git switch --create backport-321622-to-release-24.05
git cherry-pick -x 0bf10957e2679a6379f5e02e921a8f58ce18deac 0281c72ed31f2457ff01ba463cdf57cf56bc8120 c08bf286c5dcb7463a7db310523456e24ee70b3b
```
