From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brave: 1.64.122 -> 1.65.114
Date: Mon, 22 Apr 2024 18:54:13 +0000
Message-ID: <305536.c2070646948@nixpkgs.nixlore.dev>
In-Reply-To: <305536@nixpkgs.nixlore.dev>
References: <305536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305536#issuecomment-2070646948
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-305536-to-release-23.11 origin/release-23.11
cd .worktree/backport-305536-to-release-23.11
git switch --create backport-305536-to-release-23.11
git cherry-pick -x 2e123b6f6da098871fab71481c1702e7dff7aa03
```
