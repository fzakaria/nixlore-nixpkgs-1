From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_xanmod, linux_xanmod_latest: 2025-02-08 updates
Date: Wed, 12 Feb 2025 09:24:59 +0000
Message-ID: <380228.c2653105992@nixpkgs.nixlore.dev>
In-Reply-To: <380228@nixpkgs.nixlore.dev>
References: <380228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380228#issuecomment-2653105992
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-380228-to-release-24.11 origin/release-24.11
cd .worktree/backport-380228-to-release-24.11
git switch --create backport-380228-to-release-24.11
git cherry-pick -x 00eabcdf1806ecf97882619577d2c9b30c59e77a
```
