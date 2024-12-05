From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Reapply: rav1e: remove build-time dependency on libgit2
Date: Thu, 05 Dec 2024 02:34:05 +0000
Message-ID: <360999.c2518958053@nixpkgs.nixlore.dev>
In-Reply-To: <360999@nixpkgs.nixlore.dev>
References: <360999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360999#issuecomment-2518958053
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-24.11
git worktree add -d .worktree/backport-360999-to-staging-24.11 origin/staging-24.11
cd .worktree/backport-360999-to-staging-24.11
git switch --create backport-360999-to-staging-24.11
git cherry-pick -x b80ae990684936b8c84825e27929cb5b11483dec
```
