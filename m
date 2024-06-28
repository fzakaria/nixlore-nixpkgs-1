From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wlr-layout-ui: 1.6.11 -> 1.6.14
Date: Fri, 28 Jun 2024 13:13:36 +0000
Message-ID: <322261.c2196878570@nixpkgs.nixlore.dev>
In-Reply-To: <322261@nixpkgs.nixlore.dev>
References: <322261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322261#issuecomment-2196878570
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-322261-to-release-24.05 origin/release-24.05
cd .worktree/backport-322261-to-release-24.05
git switch --create backport-322261-to-release-24.05
git cherry-pick -x 6a1ada4d048fd67e17b2399591e50905d2fc74e9
```
