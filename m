From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] OWNERS: set ZFS owners
Date: Thu, 20 Mar 2025 17:54:51 +0000
Message-ID: <391598.c2741252440@nixpkgs.nixlore.dev>
In-Reply-To: <391598@nixpkgs.nixlore.dev>
References: <391598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391598#issuecomment-2741252440
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-391598-to-release-24.11 origin/release-24.11
cd .worktree/backport-391598-to-release-24.11
git switch --create backport-391598-to-release-24.11
git cherry-pick -x 46a13b407fe3cba41b1f074749d903e02d595683
```
