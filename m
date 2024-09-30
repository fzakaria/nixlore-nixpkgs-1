From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] miniflux: 2.2.0 -> 2.2.1
Date: Mon, 30 Sep 2024 16:54:21 +0000
Message-ID: <345383.c2383709347@nixpkgs.nixlore.dev>
In-Reply-To: <345383@nixpkgs.nixlore.dev>
References: <345383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345383#issuecomment-2383709347
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-345383-to-release-24.05 origin/release-24.05
cd .worktree/backport-345383-to-release-24.05
git switch --create backport-345383-to-release-24.05
git cherry-pick -x 2a6f48769c9766c862e72f50eb2dd9ab78c224f0 1ff2dee679c55363ecec39392136f07cc6dca893 d7f0cdec396ef119fe287bf653f64c7f50f80d47
```
