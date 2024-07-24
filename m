From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm_18, lld_18: Patch to support more OpenBSD sections
Date: Wed, 24 Jul 2024 17:23:59 +0000
Message-ID: <326644.c2248539689@nixpkgs.nixlore.dev>
In-Reply-To: <326644@nixpkgs.nixlore.dev>
References: <326644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326644#issuecomment-2248539689
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-24.05
git worktree add -d .worktree/backport-326644-to-staging-24.05 origin/staging-24.05
cd .worktree/backport-326644-to-staging-24.05
git switch --create backport-326644-to-staging-24.05
git cherry-pick -x 62a46e824bb9d1059223d2918fb7e4f6acad31b2
```
