From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Linux kernel updates 2024-06-12
Date: Wed, 12 Jun 2024 16:21:00 +0000
Message-ID: <319306.c2163446590@nixpkgs.nixlore.dev>
In-Reply-To: <319306@nixpkgs.nixlore.dev>
References: <319306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319306#issuecomment-2163446590
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-319306-to-release-24.05 origin/release-24.05
cd .worktree/backport-319306-to-release-24.05
git switch --create backport-319306-to-release-24.05
git cherry-pick -x ee6d6317b4f678720dd300734815eecc6fb6c70c d1d700300084c462b3aaf67a7c66c79fa0db2c66 de7df0d3eb38ca2926d04a73e90b1b73ec850ea7 51c2144ca72d4e30c151e7acd1796e47694c4334
```
