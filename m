From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_17: 17.0.2 -> 17.0.6
Date: Mon, 27 May 2024 19:43:47 +0000
Message-ID: <272931.c2133980908@nixpkgs.nixlore.dev>
In-Reply-To: <272931@nixpkgs.nixlore.dev>
References: <272931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272931#issuecomment-2133980908
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-272931-to-release-23.11 origin/release-23.11
cd .worktree/backport-272931-to-release-23.11
git switch --create backport-272931-to-release-23.11
git cherry-pick -x 99fa28912a521a1c6c0b699cf0c2ce03426328db
```
