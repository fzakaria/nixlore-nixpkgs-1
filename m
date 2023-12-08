From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kde/gear: 23.08.3 -> 23.08.4
Date: Fri, 08 Dec 2023 13:43:10 +0000
Message-ID: <272870.c1847184602@nixpkgs.nixlore.dev>
In-Reply-To: <272870@nixpkgs.nixlore.dev>
References: <272870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272870#issuecomment-1847184602
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-272870-to-release-23.05 origin/release-23.05
cd .worktree/backport-272870-to-release-23.05
git switch --create backport-272870-to-release-23.05
git cherry-pick -x 4dd98e83c8e31f7573191c6a6a4849192f457922
```
