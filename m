From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-devedition-unwrapped: 140.0b9 -> 141.0b1
Date: Wed, 25 Jun 2025 20:45:37 +0000
Message-ID: <419680.c3006096956@nixpkgs.nixlore.dev>
In-Reply-To: <419680@nixpkgs.nixlore.dev>
References: <419680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419680#issuecomment-3006096956
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-419680-to-release-24.11 origin/release-24.11
cd .worktree/backport-419680-to-release-24.11
git switch --create backport-419680-to-release-24.11
git cherry-pick -x 02d91c78d566dc1d6510496b332ab291de145da7
```
