From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vault-bin: fix license, 1.15.2 -> 1.15.3
Date: Tue, 05 Dec 2023 22:12:09 +0000
Message-ID: <272060.c1841704093@nixpkgs.nixlore.dev>
In-Reply-To: <272060@nixpkgs.nixlore.dev>
References: <272060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272060#issuecomment-1841704093
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-272060-to-release-23.11 origin/release-23.11
cd .worktree/backport-272060-to-release-23.11
git switch --create backport-272060-to-release-23.11
git cherry-pick -x 85aa2d80defe7c7d7fec62a59aab158937fd4e2f a267c5b907e75fb81302dbda1ee8d38d050f150a
```
