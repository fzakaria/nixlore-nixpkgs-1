From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/snapper, nixos/borgbackup: Fix module doc typo
Date: Thu, 23 May 2024 23:15:37 +0000
Message-ID: <314099.c2128180047@nixpkgs.nixlore.dev>
In-Reply-To: <314099@nixpkgs.nixlore.dev>
References: <314099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314099#issuecomment-2128180047
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-314099-to-release-23.11 origin/release-23.11
cd .worktree/backport-314099-to-release-23.11
git switch --create backport-314099-to-release-23.11
git cherry-pick -x 234f4db797d0a64bd2995601f15fd12c2394157f
```
