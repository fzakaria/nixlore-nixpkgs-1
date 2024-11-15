From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes-helm: 3.16.2 -> 3.16.3
Date: Fri, 15 Nov 2024 08:29:13 +0000
Message-ID: <355815.c2478222298@nixpkgs.nixlore.dev>
In-Reply-To: <355815@nixpkgs.nixlore.dev>
References: <355815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355815#issuecomment-2478222298
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-355815-to-release-24.05 origin/release-24.05
cd .worktree/backport-355815-to-release-24.05
git switch --create backport-355815-to-release-24.05
git cherry-pick -x 447bad0ad32e45d25c8ab865fcf4d3316836dc69
```
