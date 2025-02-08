From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustic: 0.9.4 -> 0.9.5
Date: Sat, 08 Feb 2025 08:05:08 +0000
Message-ID: <362575.c2644713391@nixpkgs.nixlore.dev>
In-Reply-To: <362575@nixpkgs.nixlore.dev>
References: <362575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362575#issuecomment-2644713391
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-362575-to-release-24.11 origin/release-24.11
cd .worktree/backport-362575-to-release-24.11
git switch --create backport-362575-to-release-24.11
git cherry-pick -x a61c5e4851f0b8cdf9a41e940b0f56bb4af8812f
```
