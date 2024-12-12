From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.sqlite_fdw: 2.4.0 -> 2.5.0
Date: Thu, 12 Dec 2024 08:14:59 +0000
Message-ID: <364337.c2538120759@nixpkgs.nixlore.dev>
In-Reply-To: <364337@nixpkgs.nixlore.dev>
References: <364337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364337#issuecomment-2538120759
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-364337-to-release-24.11 origin/release-24.11
cd .worktree/backport-364337-to-release-24.11
git switch --create backport-364337-to-release-24.11
git cherry-pick -x 47b88fb0ebbf7d40ca5fcd1d9ad03efe97546010
```
