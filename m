From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php81Packages.phpstan: 1.11.8 -> 2.0.2
Date: Fri, 29 Nov 2024 09:15:08 +0000
Message-ID: <359957.c2507388254@nixpkgs.nixlore.dev>
In-Reply-To: <359957@nixpkgs.nixlore.dev>
References: <359957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359957#issuecomment-2507388254
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-359957-to-release-24.11 origin/release-24.11
cd .worktree/backport-359957-to-release-24.11
git switch --create backport-359957-to-release-24.11
git cherry-pick -x 115b31f2a3631a1cd63c76b9a83574c0d8be9d24
```
