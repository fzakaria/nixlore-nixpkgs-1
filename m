From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lx-music-desktop: 2.8.0 -> 2.9.0
Date: Tue, 27 Aug 2024 20:17:06 +0000
Message-ID: <336970.c2313431845@nixpkgs.nixlore.dev>
In-Reply-To: <336970@nixpkgs.nixlore.dev>
References: <336970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336970#issuecomment-2313431845
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-336970-to-release-24.05 origin/release-24.05
cd .worktree/backport-336970-to-release-24.05
git switch --create backport-336970-to-release-24.05
git cherry-pick -x 9897b390c994362b7d2400cfc811ea1c99695b1d
```
