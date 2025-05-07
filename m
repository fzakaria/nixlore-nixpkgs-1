From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fix(ci/eval-stats): resolve prResult symlink
Date: Wed, 07 May 2025 16:38:10 +0000
Message-ID: <404967.c2859260022@nixpkgs.nixlore.dev>
In-Reply-To: <404967@nixpkgs.nixlore.dev>
References: <404967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404967#issuecomment-2859260022
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-404967-to-release-24.11 origin/release-24.11
cd .worktree/backport-404967-to-release-24.11
git switch --create backport-404967-to-release-24.11
git cherry-pick -x c8276114ac18237c8fcf5a2e416578aab58eb393 4f64ebd02b0cf1623bf4bf13a27a7a2d1b186b2e
```
