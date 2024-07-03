From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xonsh: 0.15.1 -> 0.17.0
Date: Wed, 03 Jul 2024 03:32:42 +0000
Message-ID: <314728.c2205009699@nixpkgs.nixlore.dev>
In-Reply-To: <314728@nixpkgs.nixlore.dev>
References: <314728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314728#issuecomment-2205009699
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-314728-to-release-24.05 origin/release-24.05
cd .worktree/backport-314728-to-release-24.05
git switch --create backport-314728-to-release-24.05
git cherry-pick -x afc31073a3bb5d61825c51cadc67f75ab4d65ed0
```
