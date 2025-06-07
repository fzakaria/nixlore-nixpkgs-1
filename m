From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.pg_net: 0.14.0 -> 0.15.1
Date: Sat, 07 Jun 2025 17:10:28 +0000
Message-ID: <414784.c2952769574@nixpkgs.nixlore.dev>
In-Reply-To: <414784@nixpkgs.nixlore.dev>
References: <414784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414784#issuecomment-2952769574
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-414784-to-release-24.11 origin/release-24.11
cd .worktree/backport-414784-to-release-24.11
git switch --create backport-414784-to-release-24.11
git cherry-pick -x 8308f5ed6a8fe8b816e5668a58cf6ebc1974d163
```
