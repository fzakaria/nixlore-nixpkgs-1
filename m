From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-23.11] librewolf-unwrapped: 119.0.1-1 -> 120.0-1
Date: Sat, 02 Dec 2023 19:52:46 +0000
Message-ID: <271364.c1837239463@nixpkgs.nixlore.dev>
In-Reply-To: <271364@nixpkgs.nixlore.dev>
References: <271364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271364#issuecomment-1837239463
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-271364-to-release-23.05 origin/release-23.05
cd .worktree/backport-271364-to-release-23.05
git switch --create backport-271364-to-release-23.05
git cherry-pick -x 74834a6d5b8ebc2774b72755012ff1776a7d6d29
```
