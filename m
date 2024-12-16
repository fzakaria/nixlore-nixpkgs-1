From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.drbd: 9.2.8 -> 9.2.12
Date: Mon, 16 Dec 2024 09:45:56 +0000
Message-ID: <360238.c2545088243@nixpkgs.nixlore.dev>
In-Reply-To: <360238@nixpkgs.nixlore.dev>
References: <360238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360238#issuecomment-2545088243
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-360238-to-release-24.11 origin/release-24.11
cd .worktree/backport-360238-to-release-24.11
git switch --create backport-360238-to-release-24.11
git cherry-pick -x 35d4e5e11b67211329b89fae1459f0e2dfc245d1 9fd3fbebd30dee00412d68a6abecf8284c203af5
```
