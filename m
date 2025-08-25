From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtorrent: 0.15.4 -> 0.15.5
Date: Mon, 25 Aug 2025 03:04:21 +0000
Message-ID: <421264.c3218681653@nixpkgs.nixlore.dev>
In-Reply-To: <421264@nixpkgs.nixlore.dev>
References: <421264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421264#issuecomment-3218681653
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-421264-to-release-25.05 origin/release-25.05
cd .worktree/backport-421264-to-release-25.05
git switch --create backport-421264-to-release-25.05
git cherry-pick -x 05688076f424e3d517ae2406a74b708fdee872a1
```
