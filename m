From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] microsoft-edge: 125.0.2535.92 -> 126.0.2592.68
Date: Sun, 30 Jun 2024 08:49:09 +0000
Message-ID: <321514.c2198485689@nixpkgs.nixlore.dev>
In-Reply-To: <321514@nixpkgs.nixlore.dev>
References: <321514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321514#issuecomment-2198485689
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-321514-to-release-23.11 origin/release-23.11
cd .worktree/backport-321514-to-release-23.11
git switch --create backport-321514-to-release-23.11
git cherry-pick -x 4c5935d62c276d6784121b1221b32e4914aa9e74
```
