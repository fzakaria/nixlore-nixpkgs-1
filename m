From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gruvbox-gtk-theme: unstable-2023-05-28 -> 0-unstable-2024-06-12
Date: Fri, 14 Jun 2024 14:09:03 +0000
Message-ID: <319517.c2168132557@nixpkgs.nixlore.dev>
In-Reply-To: <319517@nixpkgs.nixlore.dev>
References: <319517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319517#issuecomment-2168132557
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-319517-to-release-24.05 origin/release-24.05
cd .worktree/backport-319517-to-release-24.05
git switch --create backport-319517-to-release-24.05
git cherry-pick -x 60f2ac2ac36203739256acc13090c6c95c027ffc
```
