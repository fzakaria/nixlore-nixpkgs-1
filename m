From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpPackages.phive: 0.15.3 -> 0.16.0
Date: Sun, 13 Apr 2025 10:24:01 +0000
Message-ID: <398318.c2799895065@nixpkgs.nixlore.dev>
In-Reply-To: <398318@nixpkgs.nixlore.dev>
References: <398318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398318#issuecomment-2799895065
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-398318-to-release-24.11 origin/release-24.11
cd .worktree/backport-398318-to-release-24.11
git switch --create backport-398318-to-release-24.11
git cherry-pick -x e76e86061b2f7e7bace0fafe483ba637ef3ae352
```
