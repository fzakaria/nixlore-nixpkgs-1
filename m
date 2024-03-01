From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tzdata: do not run check_now test
Date: Fri, 01 Mar 2024 08:13:35 +0000
Message-ID: <292480.c1972714730@nixpkgs.nixlore.dev>
In-Reply-To: <292480@nixpkgs.nixlore.dev>
References: <292480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292480#issuecomment-1972714730
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-23.11
git worktree add -d .worktree/backport-292480-to-staging-23.11 origin/staging-23.11
cd .worktree/backport-292480-to-staging-23.11
git switch --create backport-292480-to-staging-23.11
git cherry-pick -x 24b2d1bdf3ec321b6f4039bf6f348a064597cfd8
```
