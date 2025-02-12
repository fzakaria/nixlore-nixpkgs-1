From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] distribution: 3.0.0-rc.2 -> 3.0.0-rc.3
Date: Wed, 12 Feb 2025 08:59:10 +0000
Message-ID: <381396.c2653044562@nixpkgs.nixlore.dev>
In-Reply-To: <381396@nixpkgs.nixlore.dev>
References: <381396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381396#issuecomment-2653044562
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-381396-to-release-24.11 origin/release-24.11
cd .worktree/backport-381396-to-release-24.11
git switch --create backport-381396-to-release-24.11
git cherry-pick -x d78e81b69e2a2490d5434844abec7b5c4d2c371c
```
