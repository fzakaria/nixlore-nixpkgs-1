From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nvidiaPackages.beta: 545.23.06 -> 550.40.07
Date: Sun, 18 Feb 2024 21:37:21 +0000
Message-ID: <283562.c1951452709@nixpkgs.nixlore.dev>
In-Reply-To: <283562@nixpkgs.nixlore.dev>
References: <283562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283562#issuecomment-1951452709
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-283562-to-release-23.11 origin/release-23.11
cd .worktree/backport-283562-to-release-23.11
git switch --create backport-283562-to-release-23.11
git cherry-pick -x 0f71ad2021d8d8daa1c99256213051138488d6ff
```
