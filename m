From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxKernel.kernels.linux_lqx: 6.6.11-lqx1 -> 6.6.12-lqx1
Date: Thu, 18 Jan 2024 09:42:33 +0000
Message-ID: <281701.c1898130148@nixpkgs.nixlore.dev>
In-Reply-To: <281701@nixpkgs.nixlore.dev>
References: <281701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281701#issuecomment-1898130148
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-281701-to-release-23.11 origin/release-23.11
cd .worktree/backport-281701-to-release-23.11
git switch --create backport-281701-to-release-23.11
git cherry-pick -x 920cd36b52452e43a1da3f83cba4ae77da887ab6
```
