From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bozohttpd: Update source URL
Date: Fri, 15 Dec 2023 18:25:01 +0000
Message-ID: <274500.c1858313144@nixpkgs.nixlore.dev>
In-Reply-To: <274500@nixpkgs.nixlore.dev>
References: <274500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274500#issuecomment-1858313144
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-274500-to-release-23.05 origin/release-23.05
cd .worktree/backport-274500-to-release-23.05
git switch --create backport-274500-to-release-23.05
git cherry-pick -x 4fd48b710759adeaa1c5a8949e1c34e953fdeee1
```
