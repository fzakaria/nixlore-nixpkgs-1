From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tealdeer: 1.7.1 -> 1.7.2
Date: Wed, 19 Mar 2025 05:38:40 +0000
Message-ID: <391126.c2735394250@nixpkgs.nixlore.dev>
In-Reply-To: <391126@nixpkgs.nixlore.dev>
References: <391126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391126#issuecomment-2735394250
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-391126-to-release-24.11 origin/release-24.11
cd .worktree/backport-391126-to-release-24.11
git switch --create backport-391126-to-release-24.11
git cherry-pick -x aecedd2d97f3d51823f9dc7dca8689b7518a9709
```
