From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] build-support/php: minor refactoring
Date: Sun, 05 May 2024 17:07:16 +0000
Message-ID: <309314.c2094880355@nixpkgs.nixlore.dev>
In-Reply-To: <309314@nixpkgs.nixlore.dev>
References: <309314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309314#issuecomment-2094880355
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-309314-to-release-23.11 origin/release-23.11
cd .worktree/backport-309314-to-release-23.11
git switch --create backport-309314-to-release-23.11
git cherry-pick -x 6ca2dfeaec7e8ccb6bb6261a49aa35cd3b09f378 b5855e4e666231507bdde8982190d5e0486f4c47 409e640ceff14b130bc65faa1065a008249432fe d8f509a4706287a973cd37398ea683076b241650 31bdcac6a000b97719aa3de19ae554ba31655ea6
```
