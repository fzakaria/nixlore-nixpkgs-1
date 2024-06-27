From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Kernel updates for 2024-06-27
Date: Thu, 27 Jun 2024 14:14:30 +0000
Message-ID: <322908.c2194819220@nixpkgs.nixlore.dev>
In-Reply-To: <322908@nixpkgs.nixlore.dev>
References: <322908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322908#issuecomment-2194819220
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-322908-to-release-23.11 origin/release-23.11
cd .worktree/backport-322908-to-release-23.11
git switch --create backport-322908-to-release-23.11
git cherry-pick -x 07f6b665d1be6192f776fd878fce758544a77976 acca00bf2c0eccf9a7153cf9140eb972a3bc9054 5f53abdb3f1f043371786891d0d54c1577cce07f afcbbf9e95f9b91f77a6dd5eb999e68bdea4f089 660b0f4554497f7fc79b3a25a694327cd8800a8b f6c43dab739c8bcce80577c80cefeaea031c7a4f
```
