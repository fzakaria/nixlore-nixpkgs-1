From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tutanota-desktop: 235.240712.0 -> 235.240718.0
Date: Mon, 11 Nov 2024 21:51:47 +0000
Message-ID: <329317.c2469115413@nixpkgs.nixlore.dev>
In-Reply-To: <329317@nixpkgs.nixlore.dev>
References: <329317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329317#issuecomment-2469115413
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-329317-to-release-24.05 origin/release-24.05
cd .worktree/backport-329317-to-release-24.05
git switch --create backport-329317-to-release-24.05
git cherry-pick -x 272af6c543c2e868951e4b5d0107f6e3da284514
```
