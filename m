From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix: remove myself (ma27) from maintainer team
Date: Tue, 04 Jun 2024 15:12:02 +0000
Message-ID: <317203.c2147787009@nixpkgs.nixlore.dev>
In-Reply-To: <317203@nixpkgs.nixlore.dev>
References: <317203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317203#issuecomment-2147787009
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-317203-to-release-24.05 origin/release-24.05
cd .worktree/backport-317203-to-release-24.05
git switch --create backport-317203-to-release-24.05
git cherry-pick -x 7baa30273606555eb5f66876e05fc36f1ea072cb
```
