From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] albert: 0.24.3 -> 0.25.0
Date: Wed, 07 Aug 2024 15:16:00 +0000
Message-ID: <331719.c2273718349@nixpkgs.nixlore.dev>
In-Reply-To: <331719@nixpkgs.nixlore.dev>
References: <331719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331719#issuecomment-2273718349
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-331719-to-release-24.05 origin/release-24.05
cd .worktree/backport-331719-to-release-24.05
git switch --create backport-331719-to-release-24.05
git cherry-pick -x 2d06eed03ccce14f242e2a5f5da7f77b2c830df2 532ba73a97a88f0fcad8d86dc7fef9f50f9b4e33 d563ec9a5d66c8bdf4979da30df577a61ef91d21
```
