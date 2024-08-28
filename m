From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] _86Box: 4.1.1 -> 4.2
Date: Wed, 28 Aug 2024 15:21:13 +0000
Message-ID: <337701.c2315659749@nixpkgs.nixlore.dev>
In-Reply-To: <337701@nixpkgs.nixlore.dev>
References: <337701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337701#issuecomment-2315659749
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-337701-to-release-24.05 origin/release-24.05
cd .worktree/backport-337701-to-release-24.05
git switch --create backport-337701-to-release-24.05
git cherry-pick -x c50450ab84cc46b89ddb169c3f2c382ac943b485
```
