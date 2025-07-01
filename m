From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {seafile-shared,seahub}: fix python3.13
Date: Tue, 01 Jul 2025 20:02:46 +0000
Message-ID: <418675.c3025341799@nixpkgs.nixlore.dev>
In-Reply-To: <418675@nixpkgs.nixlore.dev>
References: <418675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418675#issuecomment-3025341799
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-418675-to-release-25.05 origin/release-25.05
cd .worktree/backport-418675-to-release-25.05
git switch --create backport-418675-to-release-25.05
git cherry-pick -x 1ee18e30b43903a71b066df0922d2d011b859237 51791f6d3c1ff3b57164ef8c13a39238eaa0e109
```
