From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitlab: 16.10.6 -> 16.11.4
Date: Thu, 13 Jun 2024 13:12:54 +0000
Message-ID: <319486.c2165634095@nixpkgs.nixlore.dev>
In-Reply-To: <319486@nixpkgs.nixlore.dev>
References: <319486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319486#issuecomment-2165634095
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-319486-to-release-23.11 origin/release-23.11
cd .worktree/backport-319486-to-release-23.11
git switch --create backport-319486-to-release-23.11
git cherry-pick -x 7e9c87c67b97efa5c174fde31426a5df2369ab72 e34d62d869c3fbd23ab7440628bfea28b1e176c2
```
