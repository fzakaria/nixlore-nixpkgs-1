From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sysdig: patch 'main.c' to fix build for 6.10-kernel, 0.38.0 -> 0.38.1
Date: Thu, 15 Aug 2024 02:03:20 +0000
Message-ID: <329418.c2290361378@nixpkgs.nixlore.dev>
In-Reply-To: <329418@nixpkgs.nixlore.dev>
References: <329418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329418#issuecomment-2290361378
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-329418-to-release-24.05 origin/release-24.05
cd .worktree/backport-329418-to-release-24.05
git switch --create backport-329418-to-release-24.05
git cherry-pick -x 58bae1819e47fd9cfc6955871e31766f32e31c39 5947fd237644a0413a555b3067f074e99e9260eb
```
