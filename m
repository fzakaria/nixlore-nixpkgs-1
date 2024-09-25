From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] svp: 4.5.210-2 -> 4.6.263
Date: Wed, 25 Sep 2024 08:34:23 +0000
Message-ID: <344152.c2373425832@nixpkgs.nixlore.dev>
In-Reply-To: <344152@nixpkgs.nixlore.dev>
References: <344152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344152#issuecomment-2373425832
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-344152-to-release-24.05 origin/release-24.05
cd .worktree/backport-344152-to-release-24.05
git switch --create backport-344152-to-release-24.05
git cherry-pick -x 432d89099f0440db935c9b45897e21e1477af5b7
```
