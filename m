From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] docfd: 3.0.0 -> 4.0.0
Date: Mon, 08 Apr 2024 10:53:44 +0000
Message-ID: <300470.c2042441875@nixpkgs.nixlore.dev>
In-Reply-To: <300470@nixpkgs.nixlore.dev>
References: <300470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300470#issuecomment-2042441875
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-300470-to-release-23.11 origin/release-23.11
cd .worktree/backport-300470-to-release-23.11
git switch --create backport-300470-to-release-23.11
git cherry-pick -x dee679f466f197be6bd970b32ab5585352f2cba7 cfbb643b7db1794b5c692ea5a25d18b67630bc15 e58213f7d62d2ad62ade72f2f2bb7d7001e626df d3d9a00e5e9d1422ef2673d0a95901f800973cfd
```
