From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.jinja2: 3.1.3 -> 3.1.4
Date: Mon, 06 May 2024 06:16:55 +0000
Message-ID: <309404.c2095265315@nixpkgs.nixlore.dev>
In-Reply-To: <309404@nixpkgs.nixlore.dev>
References: <309404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309404#issuecomment-2095265315
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-23.11
git worktree add -d .worktree/backport-309404-to-staging-23.11 origin/staging-23.11
cd .worktree/backport-309404-to-staging-23.11
git switch --create backport-309404-to-staging-23.11
git cherry-pick -x 50b8f1937f39f11d77e56750e7b3c2a59b2fef67
```
