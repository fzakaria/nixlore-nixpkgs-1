From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] egl-wayland: 1.1.16 -> 1.1.17
Date: Thu, 12 Dec 2024 15:20:15 +0000
Message-ID: <363780.c2539265388@nixpkgs.nixlore.dev>
In-Reply-To: <363780@nixpkgs.nixlore.dev>
References: <363780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363780#issuecomment-2539265388
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-363780-to-release-24.05 origin/release-24.05
cd .worktree/backport-363780-to-release-24.05
git switch --create backport-363780-to-release-24.05
git cherry-pick -x 71d38391714b223d67960cd011c3903f2da6edfc
```
