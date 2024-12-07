From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311: 3.11.10 -> 3.11.11
Date: Sat, 07 Dec 2024 11:45:38 +0000
Message-ID: <362260.c2525082881@nixpkgs.nixlore.dev>
In-Reply-To: <362260@nixpkgs.nixlore.dev>
References: <362260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362260#issuecomment-2525082881
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-24.05
git worktree add -d .worktree/backport-362260-to-staging-24.05 origin/staging-24.05
cd .worktree/backport-362260-to-staging-24.05
git switch --create backport-362260-to-staging-24.05
git cherry-pick -x cffb889dc8e9163d77a6b9b38399397349056589
```
