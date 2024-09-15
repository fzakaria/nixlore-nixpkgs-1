From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-dist: 0.22.0 -> 0.22.1
Date: Sun, 15 Sep 2024 08:16:55 +0000
Message-ID: <341990.c2351458815@nixpkgs.nixlore.dev>
In-Reply-To: <341990@nixpkgs.nixlore.dev>
References: <341990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341990#issuecomment-2351458815
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-341990-to-release-24.05 origin/release-24.05
cd .worktree/backport-341990-to-release-24.05
git switch --create backport-341990-to-release-24.05
git cherry-pick -x c804a3f931abd10f5c16cb53588787655e3a2f90
```
