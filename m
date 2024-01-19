From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gjs: 1.78.1 -> 1.78.3
Date: Fri, 19 Jan 2024 22:24:56 +0000
Message-ID: <279871.c1901219374@nixpkgs.nixlore.dev>
In-Reply-To: <279871@nixpkgs.nixlore.dev>
References: <279871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279871#issuecomment-1901219374
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-23.11
git worktree add -d .worktree/backport-279871-to-staging-23.11 origin/staging-23.11
cd .worktree/backport-279871-to-staging-23.11
git switch --create backport-279871-to-staging-23.11
git cherry-pick -x 234a90427a2707de5b73b4a28be51a2f8d3e5740
```
