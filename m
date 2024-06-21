From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: big opengl cleanups
Date: Fri, 21 Jun 2024 16:42:05 +0000
Message-ID: <320228.c2183088322@nixpkgs.nixlore.dev>
In-Reply-To: <320228@nixpkgs.nixlore.dev>
References: <320228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320228#issuecomment-2183088322
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-320228-to-release-24.05 origin/release-24.05
cd .worktree/backport-320228-to-release-24.05
git switch --create backport-320228-to-release-24.05
git cherry-pick -x 951601ccab7c3e8f9afa3ed78f2046863e6fa81d 98cef4c27326d0f9e521654441929c1c7c64f8e9 1e3c610b8442bb22be3ca39542894f16d3c94d5c
```
