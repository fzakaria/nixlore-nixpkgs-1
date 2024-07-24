From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dae: 0.6.0 -> 0.7.0
Date: Wed, 24 Jul 2024 02:19:10 +0000
Message-ID: <329174.c2246734095@nixpkgs.nixlore.dev>
In-Reply-To: <329174@nixpkgs.nixlore.dev>
References: <329174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329174#issuecomment-2246734095
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-329174-to-release-24.05 origin/release-24.05
cd .worktree/backport-329174-to-release-24.05
git switch --create backport-329174-to-release-24.05
git cherry-pick -x f2c069fa05372a45f150b82f2bdf00c861cdcad4
```
