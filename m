From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xorg.*: update
Date: Thu, 19 Jun 2025 07:41:10 +0000
Message-ID: <418096.c2987072384@nixpkgs.nixlore.dev>
In-Reply-To: <418096@nixpkgs.nixlore.dev>
References: <418096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418096#issuecomment-2987072384
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-25.05
git worktree add -d .worktree/backport-418096-to-staging-25.05 origin/staging-25.05
cd .worktree/backport-418096-to-staging-25.05
git switch --create backport-418096-to-staging-25.05
git cherry-pick -x 14e46eb813e638a86a836d02095d3d2689dbdbad
```
