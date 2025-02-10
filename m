From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trunk: 0.21.5 -> 0.21.7
Date: Mon, 10 Feb 2025 16:55:59 +0000
Message-ID: <376736.c2648668312@nixpkgs.nixlore.dev>
In-Reply-To: <376736@nixpkgs.nixlore.dev>
References: <376736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376736#issuecomment-2648668312
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-376736-to-release-24.11 origin/release-24.11
cd .worktree/backport-376736-to-release-24.11
git switch --create backport-376736-to-release-24.11
git cherry-pick -x 457c422df0ecf66a2d269d21a4169aded6000584
```
