From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers: updated ohheyrj
Date: Sat, 17 May 2025 21:41:30 +0000
Message-ID: <408124.c2888595883@nixpkgs.nixlore.dev>
In-Reply-To: <408124@nixpkgs.nixlore.dev>
References: <408124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408124#issuecomment-2888595883
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-408124-to-release-24.11 origin/release-24.11
cd .worktree/backport-408124-to-release-24.11
git switch --create backport-408124-to-release-24.11
git cherry-pick -x d97b8fd33a7c4b19fcf3eb9b13e624058f247ecc
```
