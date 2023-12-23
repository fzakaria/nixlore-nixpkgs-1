From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] floorp: 11.6.1 -> 11.7.1
Date: Sat, 23 Dec 2023 23:03:22 +0000
Message-ID: <275386.c1868385478@nixpkgs.nixlore.dev>
In-Reply-To: <275386@nixpkgs.nixlore.dev>
References: <275386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275386#issuecomment-1868385478
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-275386-to-release-23.11 origin/release-23.11
cd .worktree/backport-275386-to-release-23.11
git switch --create backport-275386-to-release-23.11
git cherry-pick -x 487d9295ec16bd852286397b762c7cf5f592212a
```
