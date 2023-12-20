From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nss_latest: 3.96 -> 3.96.1
Date: Wed, 20 Dec 2023 20:11:51 +0000
Message-ID: <275270.c1865070520@nixpkgs.nixlore.dev>
In-Reply-To: <275270@nixpkgs.nixlore.dev>
References: <275270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275270#issuecomment-1865070520
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-275270-to-release-23.05 origin/release-23.05
cd .worktree/backport-275270-to-release-23.05
git switch --create backport-275270-to-release-23.05
git cherry-pick -x ae2527e1e2c9136f6df8221f9851d89a12d9eb17
```
