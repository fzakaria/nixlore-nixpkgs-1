From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] netbsd.libc: Create from constituent pkgs not hack
Date: Fri, 21 Jun 2024 22:32:38 +0000
Message-ID: <321301.c2183545004@nixpkgs.nixlore.dev>
In-Reply-To: <321301@nixpkgs.nixlore.dev>
References: <321301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321301#issuecomment-2183545004
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-321301-to-release-24.05 origin/release-24.05
cd .worktree/backport-321301-to-release-24.05
git switch --create backport-321301-to-release-24.05
git cherry-pick -x 80d3b5dbf95feb3a968b890886fd8f18b549dae8 94424da4fcf5f9f1b7be9ca529c708c07e5f2161 8cc7430d51e70a8aed0df60dd1590611e9c81262 e34c3f785631eb4f613e344677c97de3e72d594d
```
