From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbeaver-bin: add webkitgkt and glib-networking for webbrowser support
Date: Thu, 05 Sep 2024 17:11:18 +0000
Message-ID: <336742.c2332245739@nixpkgs.nixlore.dev>
In-Reply-To: <336742@nixpkgs.nixlore.dev>
References: <336742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336742#issuecomment-2332245739
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-336742-to-release-24.05 origin/release-24.05
cd .worktree/backport-336742-to-release-24.05
git switch --create backport-336742-to-release-24.05
git cherry-pick -x 9c9405d81a6aa7c927b540c26fd8b69c3ebcd5ec
```
