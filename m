From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fx: 36.0.0 -> 36.0.3
Date: Sat, 31 May 2025 09:46:52 +0000
Message-ID: <410458.c2924808145@nixpkgs.nixlore.dev>
In-Reply-To: <410458@nixpkgs.nixlore.dev>
References: <410458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410458#issuecomment-2924808145
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-410458-to-release-25.05 origin/release-25.05
cd .worktree/backport-410458-to-release-25.05
git switch --create backport-410458-to-release-25.05
git cherry-pick -x 4460656436381d1f00f43b7e3b26e3fb6b4acef0
```
