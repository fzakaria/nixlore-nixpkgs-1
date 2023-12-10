From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snowflake: 2.7.0 -> 2.8.0
Date: Sun, 10 Dec 2023 01:32:48 +0000
Message-ID: <273056.c1848824516@nixpkgs.nixlore.dev>
In-Reply-To: <273056@nixpkgs.nixlore.dev>
References: <273056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273056#issuecomment-1848824516
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-273056-to-release-23.05 origin/release-23.05
cd .worktree/backport-273056-to-release-23.05
git switch --create backport-273056-to-release-23.05
git cherry-pick -x b299be8f3c5d4efc3a02f7d9bda7fe9175a7aa26
```
