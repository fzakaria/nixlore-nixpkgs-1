From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpdocumentor: 3.5.3 -> 3.6.0
Date: Fri, 10 Jan 2025 21:59:34 +0000
Message-ID: <367691.c2584426721@nixpkgs.nixlore.dev>
In-Reply-To: <367691@nixpkgs.nixlore.dev>
References: <367691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367691#issuecomment-2584426721
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-367691-to-release-24.11 origin/release-24.11
cd .worktree/backport-367691-to-release-24.11
git switch --create backport-367691-to-release-24.11
git cherry-pick -x d88d2c2a0e6fa8adf7ef38fcfe2f9415e334c1d6
```
