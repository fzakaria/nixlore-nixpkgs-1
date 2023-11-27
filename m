From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: default disable zfs_dmu_offset_next_sync to avoid data corruption
Date: Mon, 27 Nov 2023 13:36:00 +0000
Message-ID: <270275.c1827846646@nixpkgs.nixlore.dev>
In-Reply-To: <270275@nixpkgs.nixlore.dev>
References: <270275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270275#issuecomment-1827846646
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-270275-to-release-23.11 origin/release-23.11
cd .worktree/backport-270275-to-release-23.11
git switch --create backport-270275-to-release-23.11
git cherry-pick -x 9670ddc54389828b70447860821ed6521124bdd1
```
