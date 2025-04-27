From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plexamp: 4.12.0 -> 4.12.2
Date: Sun, 27 Apr 2025 03:19:06 +0000
Message-ID: <401954.c2832933009@nixpkgs.nixlore.dev>
In-Reply-To: <401954@nixpkgs.nixlore.dev>
References: <401954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401954#issuecomment-2832933009
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-401954-to-release-24.11 origin/release-24.11
cd .worktree/backport-401954-to-release-24.11
git switch --create backport-401954-to-release-24.11
git cherry-pick -x 56155776743439f5fec0badcf45abf6ca7644349
```
