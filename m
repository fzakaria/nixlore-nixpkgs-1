From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jwasm: fix install path
Date: Wed, 11 Sep 2024 21:40:56 +0000
Message-ID: <340850.c2344752265@nixpkgs.nixlore.dev>
In-Reply-To: <340850@nixpkgs.nixlore.dev>
References: <340850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340850#issuecomment-2344752265
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-340850-to-release-24.05 origin/release-24.05
cd .worktree/backport-340850-to-release-24.05
git switch --create backport-340850-to-release-24.05
git cherry-pick -x 3db409b5cbf484b2f50329cf0251f8418f519b97
```
