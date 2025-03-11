From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imagemagick: 7.1.1-44 -> 7.1.1-45
Date: Tue, 11 Mar 2025 00:00:43 +0000
Message-ID: <388762.c2712113832@nixpkgs.nixlore.dev>
In-Reply-To: <388762@nixpkgs.nixlore.dev>
References: <388762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388762#issuecomment-2712113832
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-388762-to-release-24.11 origin/release-24.11
cd .worktree/backport-388762-to-release-24.11
git switch --create backport-388762-to-release-24.11
git cherry-pick -x 428ade6d95b408cba33ffea88e018fb08eb53f0c
```
