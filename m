From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gruvbox-gtk-theme: drop dependency on gnome-shell, mutter and many more
Date: Thu, 01 Aug 2024 19:25:03 +0000
Message-ID: <331392.c2263807586@nixpkgs.nixlore.dev>
In-Reply-To: <331392@nixpkgs.nixlore.dev>
References: <331392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331392#issuecomment-2263807586
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-331392-to-release-24.05 origin/release-24.05
cd .worktree/backport-331392-to-release-24.05
git switch --create backport-331392-to-release-24.05
git cherry-pick -x 2638e899c07ebe8e41dea7960e2704d3419d0cc1
```
