From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redis: 7.2.5 -> 7.2.6
Date: Fri, 04 Oct 2024 00:43:53 +0000
Message-ID: <346203.c2392570954@nixpkgs.nixlore.dev>
In-Reply-To: <346203@nixpkgs.nixlore.dev>
References: <346203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346203#issuecomment-2392570954
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-24.05
git worktree add -d .worktree/backport-346203-to-staging-24.05 origin/staging-24.05
cd .worktree/backport-346203-to-staging-24.05
git switch --create backport-346203-to-staging-24.05
git cherry-pick -x 74aa519ba2d5a49a17fe2667884975df7cc75726
```
