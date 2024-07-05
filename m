From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maintainers: remove ivar
Date: Fri, 05 Jul 2024 18:39:39 +0000
Message-ID: <322266.c2211275580@nixpkgs.nixlore.dev>
In-Reply-To: <322266@nixpkgs.nixlore.dev>
References: <322266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322266#issuecomment-2211275580
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-322266-to-release-24.05 origin/release-24.05
cd .worktree/backport-322266-to-release-24.05
git switch --create backport-322266-to-release-24.05
git cherry-pick -x 71e728d3b8ad736e4a909231e2d657eeb12a3b6d a90e61f9c576c1af97283bfcdf9bfde3aea37f53
```
