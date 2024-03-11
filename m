From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpExtensions.dom: fix lowest extensions
Date: Mon, 11 Mar 2024 15:38:30 +0000
Message-ID: <295011.c1988740342@nixpkgs.nixlore.dev>
In-Reply-To: <295011@nixpkgs.nixlore.dev>
References: <295011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295011#issuecomment-1988740342
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-295011-to-release-23.11 origin/release-23.11
cd .worktree/backport-295011-to-release-23.11
git switch --create backport-295011-to-release-23.11
git cherry-pick -x 47195dc3d9408e3c1a3c32c9e3fa87b165966d11
```
