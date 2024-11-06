From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.cupy: 13.0->13.2, patch to find libcudart-static
Date: Wed, 06 Nov 2024 17:00:07 +0000
Message-ID: <324672.c2460315585@nixpkgs.nixlore.dev>
In-Reply-To: <324672@nixpkgs.nixlore.dev>
References: <324672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324672#issuecomment-2460315585
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-324672-to-release-24.05 origin/release-24.05
cd .worktree/backport-324672-to-release-24.05
git switch --create backport-324672-to-release-24.05
git cherry-pick -x 6d785b5787d2ee1f37de66f6d8e31a44ba3e8bc2 eb06541057f68e01726e3ffc7ae555c252b90364
```
