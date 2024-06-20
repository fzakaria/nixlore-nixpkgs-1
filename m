From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprutils: 0.1.2 -> 0.1.4
Date: Thu, 20 Jun 2024 07:18:41 +0000
Message-ID: <321069.c2179986352@nixpkgs.nixlore.dev>
In-Reply-To: <321069@nixpkgs.nixlore.dev>
References: <321069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321069#issuecomment-2179986352
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-321069-to-release-24.05 origin/release-24.05
cd .worktree/backport-321069-to-release-24.05
git switch --create backport-321069-to-release-24.05
git cherry-pick -x dda39b703d8760ddf05a10031ea3d246d406127b
```
