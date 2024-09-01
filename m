From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.coconut: 3.1.1 -> 3.1.2
Date: Sun, 01 Sep 2024 19:39:57 +0000
Message-ID: <338829.c2323472909@nixpkgs.nixlore.dev>
In-Reply-To: <338829@nixpkgs.nixlore.dev>
References: <338829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338829#issuecomment-2323472909
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-338829-to-release-24.05 origin/release-24.05
cd .worktree/backport-338829-to-release-24.05
git switch --create backport-338829-to-release-24.05
git cherry-pick -x 3cf8c66fe83d7fa47cb81b9020820d405831178a
```
