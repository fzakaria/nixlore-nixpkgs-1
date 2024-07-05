From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] prismlauncher: 8.3 -> 8.4; refactor
Date: Fri, 05 Jul 2024 18:29:04 +0000
Message-ID: <321851.c2211264264@nixpkgs.nixlore.dev>
In-Reply-To: <321851@nixpkgs.nixlore.dev>
References: <321851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321851#issuecomment-2211264264
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-321851-to-release-24.05 origin/release-24.05
cd .worktree/backport-321851-to-release-24.05
git switch --create backport-321851-to-release-24.05
git cherry-pick -x dce34fd38b6cd06d2938807c74e731b81f677da6 b40318aaf71299220228c71a3b14fd1d2880eb37 88039bb875585904972c9598a681e63ed2a18263 40581e9eed5ec929a67e0c4109a8e83dbeb12f63 ea1cf5da523b1febfa5078a2c5db09fd056ffe92 3b2969b1a569e1f95ad0e51b8fdb05f76efdf1cc 94ad1c37a84a2065fe30470125d577aa5e3b3994
```
