From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] warp-terminal: Add Aarch64 support
Date: Wed, 28 Aug 2024 18:45:54 +0000
Message-ID: <337811.c2316031468@nixpkgs.nixlore.dev>
In-Reply-To: <337811@nixpkgs.nixlore.dev>
References: <337811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337811#issuecomment-2316031468
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-337811-to-release-24.05 origin/release-24.05
cd .worktree/backport-337811-to-release-24.05
git switch --create backport-337811-to-release-24.05
git cherry-pick -x a9750940a48b68329a33a4c588900428d89cc02e
```
