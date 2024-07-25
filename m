From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm_18, lld_18: Patch to support more OpenBSD sections
Date: Thu, 25 Jul 2024 04:31:30 +0000
Message-ID: <326644.c2249358749@nixpkgs.nixlore.dev>
In-Reply-To: <326644@nixpkgs.nixlore.dev>
References: <326644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326644#issuecomment-2249358749
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-326644-to-release-24.05 origin/release-24.05
cd .worktree/backport-326644-to-release-24.05
git switch --create backport-326644-to-release-24.05
git cherry-pick -x 62a46e824bb9d1059223d2918fb7e4f6acad31b2
```
