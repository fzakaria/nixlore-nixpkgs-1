From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] authenticator: 4.6.0 -> 4.6.2
Date: Sun, 30 Mar 2025 03:36:43 +0000
Message-ID: <394179.c2764366045@nixpkgs.nixlore.dev>
In-Reply-To: <394179@nixpkgs.nixlore.dev>
References: <394179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394179#issuecomment-2764366045
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-394179-to-release-24.11 origin/release-24.11
cd .worktree/backport-394179-to-release-24.11
git switch --create backport-394179-to-release-24.11
git cherry-pick -x c0f55b6a07ed24c626b74af726b45998d1e4e48f 75de78d637ca8ca050e251c3e3fac8e889558a80 dbb90e1bf64a34678120bdaa2d06cd6b78c35722
```
