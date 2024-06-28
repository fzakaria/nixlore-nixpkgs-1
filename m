From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs_20: 20.14.0 -> 20.15.0
Date: Fri, 28 Jun 2024 10:02:08 +0000
Message-ID: <321292.c2196552808@nixpkgs.nixlore.dev>
In-Reply-To: <321292@nixpkgs.nixlore.dev>
References: <321292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321292#issuecomment-2196552808
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-321292-to-release-24.05 origin/release-24.05
cd .worktree/backport-321292-to-release-24.05
git switch --create backport-321292-to-release-24.05
git cherry-pick -x c1a9808e31ab0be4f63d61f0e863d7a29d3bcc98
```
