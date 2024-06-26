From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pymilter: 1.0.5 -> 1.0.6; replace bsddb3 with berkleydb
Date: Wed, 26 Jun 2024 08:39:37 +0000
Message-ID: <321940.c2191140580@nixpkgs.nixlore.dev>
In-Reply-To: <321940@nixpkgs.nixlore.dev>
References: <321940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321940#issuecomment-2191140580
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-321940-to-release-24.05 origin/release-24.05
cd .worktree/backport-321940-to-release-24.05
git switch --create backport-321940-to-release-24.05
git cherry-pick -x ba901e926340da4cd7a684c4efcb75349fd3e09b
```
