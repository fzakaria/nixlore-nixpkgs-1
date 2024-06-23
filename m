From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs and org: backport a security fix
Date: Sun, 23 Jun 2024 23:49:26 +0000
Message-ID: <321871.c2185364295@nixpkgs.nixlore.dev>
In-Reply-To: <321871@nixpkgs.nixlore.dev>
References: <321871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321871#issuecomment-2185364295
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-321871-to-release-24.05 origin/release-24.05
cd .worktree/backport-321871-to-release-24.05
git switch --create backport-321871-to-release-24.05
git cherry-pick -x aa45c7e67ddb4fc1a8f033cbfe30bb8f1b5adfee 18cbc36a603f486ef5473257ea1a56c7125cc377
```
