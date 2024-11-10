From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] brave: 1.71.121 -> 1.71.123; refactor and nixfmt-rfc-style
Date: Sun, 10 Nov 2024 17:46:43 +0000
Message-ID: <354114.c2466823975@nixpkgs.nixlore.dev>
In-Reply-To: <354114@nixpkgs.nixlore.dev>
References: <354114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354114#issuecomment-2466823975
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-354114-to-release-24.05 origin/release-24.05
cd .worktree/backport-354114-to-release-24.05
git switch --create backport-354114-to-release-24.05
git cherry-pick -x d037904ba3edcc645ddc8893dff4fce2b3258b00 301751f1c1bb0afdb9482093f88e370afed527b5 7135b364b6e3639d96a1f3909161110c07d0b927
```
