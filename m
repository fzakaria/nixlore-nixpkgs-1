From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.astropy: apply patch removing the usage of polyfill.io
Date: Mon, 01 Jul 2024 05:45:18 +0000
Message-ID: <323658.c2199285910@nixpkgs.nixlore.dev>
In-Reply-To: <323658@nixpkgs.nixlore.dev>
References: <323658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323658#issuecomment-2199285910
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-323658-to-release-24.05 origin/release-24.05
cd .worktree/backport-323658-to-release-24.05
git switch --create backport-323658-to-release-24.05
git cherry-pick -x abde345eca6de5a6dfa07cbc3cfda7dfd1a52648
```
