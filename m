From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs_2_2: 2.2.5 -> 2.2.6
Date: Sat, 07 Sep 2024 16:38:22 +0000
Message-ID: <339696.c2335880992@nixpkgs.nixlore.dev>
In-Reply-To: <339696@nixpkgs.nixlore.dev>
References: <339696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339696#issuecomment-2335880992
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-339696-to-release-24.05 origin/release-24.05
cd .worktree/backport-339696-to-release-24.05
git switch --create backport-339696-to-release-24.05
git cherry-pick -x 636134b8ed2112412c1da441b4cc4d47a24e3bd3
```
