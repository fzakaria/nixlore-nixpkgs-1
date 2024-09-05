From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zfs_2_2: 2.2.4 -> 2.2.5
Date: Thu, 05 Sep 2024 21:14:22 +0000
Message-ID: <332848.c2332640748@nixpkgs.nixlore.dev>
In-Reply-To: <332848@nixpkgs.nixlore.dev>
References: <332848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332848#issuecomment-2332640748
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-332848-to-release-24.05 origin/release-24.05
cd .worktree/backport-332848-to-release-24.05
git switch --create backport-332848-to-release-24.05
git cherry-pick -x 8d0db928289e0d3fd8fbefad0a15b3e6c734fb2e fde7c3afb37e7a9d4be39e112b4b8f0bd6f75352
```
