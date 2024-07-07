From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] envision: init at 0-unstable-2024-06-23
Date: Sun, 07 Jul 2024 19:40:56 +0000
Message-ID: <321015.c2212549002@nixpkgs.nixlore.dev>
In-Reply-To: <321015@nixpkgs.nixlore.dev>
References: <321015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321015#issuecomment-2212549002
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-321015-to-release-24.05 origin/release-24.05
cd .worktree/backport-321015-to-release-24.05
git switch --create backport-321015-to-release-24.05
git cherry-pick -x b9d225182c390ca02b1a0d068a7f12c1c838d538 454883d85b75b2d8209a16346cc405d9799925a8 2e8c8e490594509eb413a4ae3d9402db194d14e7
```
