From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kernel updates for 2025-04-30
Date: Sat, 31 May 2025 06:52:58 +0000
Message-ID: <412526.c2924524578@nixpkgs.nixlore.dev>
In-Reply-To: <412526@nixpkgs.nixlore.dev>
References: <412526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412526#issuecomment-2924524578
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-412526-to-release-24.11 origin/release-24.11
cd .worktree/backport-412526-to-release-24.11
git switch --create backport-412526-to-release-24.11
git cherry-pick -x c40e658fdd821b0d985d469a665e26a67d256c1d b019dcab339cf0031956006208edd1757801e09f
```
