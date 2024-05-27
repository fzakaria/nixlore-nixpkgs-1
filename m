From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_git.mlir: init
Date: Mon, 27 May 2024 19:24:04 +0000
Message-ID: <290767.c2133963843@nixpkgs.nixlore.dev>
In-Reply-To: <290767@nixpkgs.nixlore.dev>
References: <290767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290767#issuecomment-2133963843
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-290767-to-release-23.11 origin/release-23.11
cd .worktree/backport-290767-to-release-23.11
git switch --create backport-290767-to-release-23.11
git cherry-pick -x 276b313a2b80f47e5c665717f0ac47e2457d5b24
```
