From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boehmgc: disable tests on aarch64-linux
Date: Mon, 27 May 2024 07:04:46 +0000
Message-ID: <309418.c2132784674@nixpkgs.nixlore.dev>
In-Reply-To: <309418@nixpkgs.nixlore.dev>
References: <309418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309418#issuecomment-2132784674
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-24.05
git worktree add -d .worktree/backport-309418-to-staging-24.05 origin/staging-24.05
cd .worktree/backport-309418-to-staging-24.05
git switch --create backport-309418-to-staging-24.05
git cherry-pick -x 14c3b26610dcc86311393a2c0e3f01df048127fd
```
