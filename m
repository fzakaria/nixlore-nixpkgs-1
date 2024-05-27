From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_17.mlir: cleanup
Date: Mon, 27 May 2024 19:23:05 +0000
Message-ID: <291050.c2133963049@nixpkgs.nixlore.dev>
In-Reply-To: <291050@nixpkgs.nixlore.dev>
References: <291050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291050#issuecomment-2133963049
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-291050-to-release-23.11 origin/release-23.11
cd .worktree/backport-291050-to-release-23.11
git switch --create backport-291050-to-release-23.11
git cherry-pick -x 023bc57dcc9a464314da2740ef056a740726f6ef
```
