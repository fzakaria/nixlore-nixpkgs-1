From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bash: 5.2p26 -> 5.2p32; add upstream fix for `pop_var_context` error
Date: Thu, 01 Aug 2024 17:23:32 +0000
Message-ID: <331540.c2263581618@nixpkgs.nixlore.dev>
In-Reply-To: <331540@nixpkgs.nixlore.dev>
References: <331540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331540#issuecomment-2263581618
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-24.05
git worktree add -d .worktree/backport-331540-to-staging-24.05 origin/staging-24.05
cd .worktree/backport-331540-to-staging-24.05
git switch --create backport-331540-to-staging-24.05
git cherry-pick -x a76707e813b56ed367c0683ad7e2e4a06248c5d2 b62cfa99c3583b5c77490b0875390d0d813706a5
```
