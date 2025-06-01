From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nekoray: fix TUN functionality
Date: Sun, 01 Jun 2025 03:22:12 +0000
Message-ID: <410840.c2926373945@nixpkgs.nixlore.dev>
In-Reply-To: <410840@nixpkgs.nixlore.dev>
References: <410840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410840#issuecomment-2926373945
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-410840-to-release-25.05 origin/release-25.05
cd .worktree/backport-410840-to-release-25.05
git switch --create backport-410840-to-release-25.05
git cherry-pick -x 13b813546c513c05368cc5b03e68c51d36e569c4 49a60b722eb4a7b12f3d1e4945d0728d9b60aebd 9b5b98b1831dc18586dc3546f98764b55cb0aeb6
```
