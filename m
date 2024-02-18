From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gh: 2.44.0 -> 2.44.1
Date: Sun, 18 Feb 2024 09:43:21 +0000
Message-ID: <289648.c1951057085@nixpkgs.nixlore.dev>
In-Reply-To: <289648@nixpkgs.nixlore.dev>
References: <289648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289648#issuecomment-1951057085
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-289648-to-release-23.11 origin/release-23.11
cd .worktree/backport-289648-to-release-23.11
git switch --create backport-289648-to-release-23.11
git cherry-pick -x b6c4a6dd6223d8cb2e019def289aae2e83daff09
```
