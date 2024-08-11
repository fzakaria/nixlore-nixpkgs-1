From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-workspace: 1.4.0 -> 1.5.0
Date: Sun, 11 Aug 2024 07:05:01 +0000
Message-ID: <333751.c2282649850@nixpkgs.nixlore.dev>
In-Reply-To: <333751@nixpkgs.nixlore.dev>
References: <333751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333751#issuecomment-2282649850
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-333751-to-release-24.05 origin/release-24.05
cd .worktree/backport-333751-to-release-24.05
git switch --create backport-333751-to-release-24.05
git cherry-pick -x 168c78599e6c9c57aa3ddf5bb17cdc27a6020156
```
