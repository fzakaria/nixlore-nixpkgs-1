From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpExtensions.swoole: 6.0.1 -> 6.0.2
Date: Sun, 23 Mar 2025 22:21:16 +0000
Message-ID: <392537.c2746511221@nixpkgs.nixlore.dev>
In-Reply-To: <392537@nixpkgs.nixlore.dev>
References: <392537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392537#issuecomment-2746511221
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-392537-to-release-24.11 origin/release-24.11
cd .worktree/backport-392537-to-release-24.11
git switch --create backport-392537-to-release-24.11
git cherry-pick -x 8878aeb3249c92fb3d5f308dfed6829e2384e848
```
