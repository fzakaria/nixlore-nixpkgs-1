From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild-ng: add FLAKE_FLAGS to nix copy
Date: Tue, 24 Jun 2025 21:03:34 +0000
Message-ID: <419594.c3001853603@nixpkgs.nixlore.dev>
In-Reply-To: <419594@nixpkgs.nixlore.dev>
References: <419594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419594#issuecomment-3001853603
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-419594-to-release-25.05 origin/release-25.05
cd .worktree/backport-419594-to-release-25.05
git switch --create backport-419594-to-release-25.05
git cherry-pick -x 12e016d32db7b271c1985e8f3e29a441d3d99845 88fcdf4ef80148190465ff78c262d6d651813bb8
```
