From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gallery-dl: 1.27.3 -> 1.27.4
Date: Fri, 06 Sep 2024 20:35:55 +0000
Message-ID: <340064.c2334772848@nixpkgs.nixlore.dev>
In-Reply-To: <340064@nixpkgs.nixlore.dev>
References: <340064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340064#issuecomment-2334772848
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-340064-to-release-24.05 origin/release-24.05
cd .worktree/backport-340064-to-release-24.05
git switch --create backport-340064-to-release-24.05
git cherry-pick -x 96acd3592dc24dc3ab620bd7c80fc9494c48d84c
```
