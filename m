From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s_1_30: 1.30.2+k3s2 -> 1.30.3+k3s1
Date: Fri, 16 Aug 2024 11:45:37 +0000
Message-ID: <334425.c2293358308@nixpkgs.nixlore.dev>
In-Reply-To: <334425@nixpkgs.nixlore.dev>
References: <334425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334425#issuecomment-2293358308
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-334425-to-release-24.05 origin/release-24.05
cd .worktree/backport-334425-to-release-24.05
git switch --create backport-334425-to-release-24.05
git cherry-pick -x 13068a8eb513926e450891807ad427e75131719a
```
