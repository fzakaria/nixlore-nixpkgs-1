From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maintainers: remove wolfangaukang
Date: Mon, 22 Jul 2024 13:13:25 +0000
Message-ID: <321760.c2242930800@nixpkgs.nixlore.dev>
In-Reply-To: <321760@nixpkgs.nixlore.dev>
References: <321760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321760#issuecomment-2242930800
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-321760-to-release-24.05 origin/release-24.05
cd .worktree/backport-321760-to-release-24.05
git switch --create backport-321760-to-release-24.05
git cherry-pick -x 7e1ff7bd737691d877911fef537ccbf1713b6542 29d721b3b2e2043ffd1badd28a7f793349a23dec
```
