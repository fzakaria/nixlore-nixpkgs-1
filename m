From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [24.11 backport] nodejs_20: 20.18.0 -> 20.18.1
Date: Wed, 20 Nov 2024 22:36:03 +0000
Message-ID: <357686.c2489674745@nixpkgs.nixlore.dev>
In-Reply-To: <357686@nixpkgs.nixlore.dev>
References: <357686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357686#issuecomment-2489674745
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-24.05
git worktree add -d .worktree/backport-357686-to-staging-24.05 origin/staging-24.05
cd .worktree/backport-357686-to-staging-24.05
git switch --create backport-357686-to-staging-24.05
git cherry-pick -x a8ae089509e1f915decfea7df6d59a5fa3c2b861
```
