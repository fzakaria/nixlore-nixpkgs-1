From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab: 17.3.7 -> 17.5.2
Date: Sat, 30 Nov 2024 08:51:49 +0000
Message-ID: <360160.c2508891394@nixpkgs.nixlore.dev>
In-Reply-To: <360160@nixpkgs.nixlore.dev>
References: <360160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360160#issuecomment-2508891394
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-360160-to-release-24.05 origin/release-24.05
cd .worktree/backport-360160-to-release-24.05
git switch --create backport-360160-to-release-24.05
git cherry-pick -x eebd4c3b0133cf3579e2a2c45e0657cccbf9c850
```
