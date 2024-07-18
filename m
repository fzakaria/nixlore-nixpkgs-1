From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Kernel updates for 2024-07-18
Date: Thu, 18 Jul 2024 14:32:18 +0000
Message-ID: <328179.c2236724170@nixpkgs.nixlore.dev>
In-Reply-To: <328179@nixpkgs.nixlore.dev>
References: <328179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328179#issuecomment-2236724170
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-328179-to-release-24.05 origin/release-24.05
cd .worktree/backport-328179-to-release-24.05
git switch --create backport-328179-to-release-24.05
git cherry-pick -x d272031250d3c5a9f437711a34468f852bd1bcd1 d63fd8f569695f65f8cd7f7247e2076a657618f4 b4a1a789941c303672e6b1d2bca84fdb569c0b7e 1964afd6dce21657c5af55d2f79d88acb3e12d73 967bd016088a10a11dcba4978a39ebf6d8349eb7 9bc4163423e86b7420029e20b3b47a869d905caf fe97c4d5c5f70876842be6064959a298b8766b1a 23f15041a284e227e2f817dd46788bdb3f0468a6 d811812da47f2ff38be08cd26e1a2331180cc20d 8fe470008141f100c45774525f90ed55a7bbbb96
```
