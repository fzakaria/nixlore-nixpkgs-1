From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] zfs: rename zfsStable -> zfs_2_2; zfsUnstable -> zfs_unstable; remove enableUnstable option in favor of package
Date: Fri, 01 Mar 2024 15:09:41 +0000
Message-ID: <291951.c1973363012@nixpkgs.nixlore.dev>
In-Reply-To: <291951@nixpkgs.nixlore.dev>
References: <291951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291951#issuecomment-1973363012
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-291951-to-release-23.11 origin/release-23.11
cd .worktree/backport-291951-to-release-23.11
git switch --create backport-291951-to-release-23.11
git cherry-pick -x dcff4f831836e249db5e808aeac6ca71d498cdc7 1c846675398059067b6ad147abc6a7877c4b8368 ce5b1e007e1eb96e5df296e33ed884b70dc19250 929fcf93358a833003435c0f74b9bd993f9546d0 2e36c49949f90f14a2ffcc002c8f411b725022d2 1f32eb724ddc9e27573266756c390a6bdcca4439 29a1b11f916e5994f7ad23039ae21945df99247c
```
