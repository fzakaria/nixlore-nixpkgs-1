From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] libxml2: bump to tip of 2.14 branch
Date: Wed, 18 Jun 2025 17:22:12 +0000
Message-ID: <414734.c2985123595@nixpkgs.nixlore.dev>
In-Reply-To: <414734@nixpkgs.nixlore.dev>
References: <414734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414734#issuecomment-2985123595
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-25.05
git worktree add -d .worktree/backport-414734-to-staging-25.05 origin/staging-25.05
cd .worktree/backport-414734-to-staging-25.05
git switch --create backport-414734-to-staging-25.05
git cherry-pick -x 2c5c02846e7591d1ceae61e4019237a919b1fca0
```
