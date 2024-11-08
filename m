From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] skeditor: add desktopitem
Date: Fri, 08 Nov 2024 09:20:23 +0000
Message-ID: <352836.c2464210031@nixpkgs.nixlore.dev>
In-Reply-To: <352836@nixpkgs.nixlore.dev>
References: <352836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352836#issuecomment-2464210031
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-352836-to-release-24.05 origin/release-24.05
cd .worktree/backport-352836-to-release-24.05
git switch --create backport-352836-to-release-24.05
git cherry-pick -x efab9a3e06f5af88fda6c619941218206b68eb73
```
