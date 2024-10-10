From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscodium: 1.94.0 -> 1.94.1
Date: Thu, 10 Oct 2024 08:09:29 +0000
Message-ID: <347587.c2404383783@nixpkgs.nixlore.dev>
In-Reply-To: <347587@nixpkgs.nixlore.dev>
References: <347587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347587#issuecomment-2404383783
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-347587-to-release-24.05 origin/release-24.05
cd .worktree/backport-347587-to-release-24.05
git switch --create backport-347587-to-release-24.05
git cherry-pick -x e2f567b753ecbc22af221031e9d143e8f5055db2
```
