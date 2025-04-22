From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpPackages.phpstan: 2.1.11 -> 2.1.12
Date: Tue, 22 Apr 2025 20:38:40 +0000
Message-ID: <400931.c2822432739@nixpkgs.nixlore.dev>
In-Reply-To: <400931@nixpkgs.nixlore.dev>
References: <400931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400931#issuecomment-2822432739
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-400931-to-release-24.11 origin/release-24.11
cd .worktree/backport-400931-to-release-24.11
git switch --create backport-400931-to-release-24.11
git cherry-pick -x 70566d844ea43f614e99d946eb61a576ab5f2dc4
```
