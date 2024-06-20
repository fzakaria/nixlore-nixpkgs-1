From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librewolf-unwrapped: 126.0.1-1 -> 127.0-1
Date: Thu, 20 Jun 2024 15:56:23 +0000
Message-ID: <321228.c2181038690@nixpkgs.nixlore.dev>
In-Reply-To: <321228@nixpkgs.nixlore.dev>
References: <321228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321228#issuecomment-2181038690
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-321228-to-release-24.05 origin/release-24.05
cd .worktree/backport-321228-to-release-24.05
git switch --create backport-321228-to-release-24.05
git cherry-pick -x ef31f3e3d79110d42e38925cd9dbad2d9b153079
```
