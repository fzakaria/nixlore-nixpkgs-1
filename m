From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nix: security updates for 2.24, 2.26, 2.28 and 2.29
Date: Tue, 24 Jun 2025 14:37:32 +0000
Message-ID: <419575.c3000773571@nixpkgs.nixlore.dev>
In-Reply-To: <419575@nixpkgs.nixlore.dev>
References: <419575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419575#issuecomment-3000773571
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-419575-to-release-24.11 origin/release-24.11
cd .worktree/backport-419575-to-release-24.11
git switch --create backport-419575-to-release-24.11
git cherry-pick -x 3d27c5f2485588fd7f61eb2e0ead168d2b94addc 639ad310605baa85093cdb0692759aedaaa02780 a1eacc0a2ce4a4de3c7fd523ddb26c2d95a01fd1 923146e9275bd0a4331669c1c9f800fe59253b23
```
