From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] surrealdb: 2.3.1 -> 2.3.2
Date: Thu, 18 Dec 2025 15:37:04 +0000
Message-ID: <407359.c3670888081@nixpkgs.nixlore.dev>
In-Reply-To: <407359@nixpkgs.nixlore.dev>
References: <407359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407359#issuecomment-3670888081
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-407359-to-release-25.05 origin/release-25.05
cd .worktree/backport-407359-to-release-25.05
git switch --create backport-407359-to-release-25.05
git cherry-pick -x 03b15b8825bdceb738124f59f56f90ed31a2c3be
```
