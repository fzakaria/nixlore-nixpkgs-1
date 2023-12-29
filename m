From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.oelint-parser: 2.12.1 -> 2.12.3
Date: Fri, 29 Dec 2023 01:27:42 +0000
Message-ID: <277378.c1871662054@nixpkgs.nixlore.dev>
In-Reply-To: <277378@nixpkgs.nixlore.dev>
References: <277378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277378#issuecomment-1871662054
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-277378-to-release-23.11 origin/release-23.11
cd .worktree/backport-277378-to-release-23.11
git switch --create backport-277378-to-release-23.11
git cherry-pick -x 41c97a952d1024f173b3ff125ff47600ff648db8
```
