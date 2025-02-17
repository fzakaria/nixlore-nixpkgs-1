From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pnpm: 10.4.0 -> 10.4.1
Date: Mon, 17 Feb 2025 08:58:33 +0000
Message-ID: <382778.c2662455254@nixpkgs.nixlore.dev>
In-Reply-To: <382778@nixpkgs.nixlore.dev>
References: <382778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382778#issuecomment-2662455254
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-382778-to-release-24.11 origin/release-24.11
cd .worktree/backport-382778-to-release-24.11
git switch --create backport-382778-to-release-24.11
git cherry-pick -x 4b13f0723830f7af086a123a5e5e2c5ab91732da
```
