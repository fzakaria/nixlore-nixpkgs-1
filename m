From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hextazy: 0.4 -> 0.6
Date: Wed, 04 Sep 2024 06:59:10 +0000
Message-ID: <329376.c2328067332@nixpkgs.nixlore.dev>
In-Reply-To: <329376@nixpkgs.nixlore.dev>
References: <329376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329376#issuecomment-2328067332
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-329376-to-release-24.05 origin/release-24.05
cd .worktree/backport-329376-to-release-24.05
git switch --create backport-329376-to-release-24.05
git cherry-pick -x cd833e70dc45e5117fa751d77a1a7dbf04b176f2
```
