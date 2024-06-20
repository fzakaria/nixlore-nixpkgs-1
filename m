From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lix: 2.90-beta.1 -> 2.90.0-rc1
Date: Thu, 20 Jun 2024 11:34:48 +0000
Message-ID: <321215.c2180456847@nixpkgs.nixlore.dev>
In-Reply-To: <321215@nixpkgs.nixlore.dev>
References: <321215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321215#issuecomment-2180456847
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-321215-to-release-24.05 origin/release-24.05
cd .worktree/backport-321215-to-release-24.05
git switch --create backport-321215-to-release-24.05
git cherry-pick -x 0f915671e8733dd0e8e255146ea7eed7b26083b9
```
