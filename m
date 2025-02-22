From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] microsoft-edge: 132.0.2957.140 -> 133.0.3065.69
Date: Sat, 22 Feb 2025 16:42:46 +0000
Message-ID: <384007.c2676298396@nixpkgs.nixlore.dev>
In-Reply-To: <384007@nixpkgs.nixlore.dev>
References: <384007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384007#issuecomment-2676298396
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-384007-to-release-24.11 origin/release-24.11
cd .worktree/backport-384007-to-release-24.11
git switch --create backport-384007-to-release-24.11
git cherry-pick -x 93516500fdfc0ebeac4410c3bdd4e805698da2f0
```
