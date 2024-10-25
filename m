From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "linux_testing: disable NFS_LOCALIO on aarch64-linux"
Date: Fri, 25 Oct 2024 10:41:43 +0000
Message-ID: <350946.c2437459955@nixpkgs.nixlore.dev>
In-Reply-To: <350946@nixpkgs.nixlore.dev>
References: <350946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350946#issuecomment-2437459955
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-350946-to-release-24.05 origin/release-24.05
cd .worktree/backport-350946-to-release-24.05
git switch --create backport-350946-to-release-24.05
git cherry-pick -x b11a5a83380f30cb6f796b7c91b7411162285a29
```
