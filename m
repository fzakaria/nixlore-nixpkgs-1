From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zfs_2_1: init at 2.1.13
Date: Sun, 26 Nov 2023 11:47:27 +0000
Message-ID: <269452.c1826761676@nixpkgs.nixlore.dev>
In-Reply-To: <269452@nixpkgs.nixlore.dev>
References: <269452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269452#issuecomment-1826761676
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-269452-to-release-23.05 origin/release-23.05
cd .worktree/backport-269452-to-release-23.05
git switch --create backport-269452-to-release-23.05
git cherry-pick -x e04c0b0d99fb66e4ab52dc47840f237f92242c4f b026c45bf62b0c14836e8f30ce870336456218ee
```
