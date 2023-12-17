From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: Added update script
Date: Sun, 17 Dec 2023 15:21:07 +0000
Message-ID: <272645.c1859200497@nixpkgs.nixlore.dev>
In-Reply-To: <272645@nixpkgs.nixlore.dev>
References: <272645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272645#issuecomment-1859200497
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-272645-to-release-23.11 origin/release-23.11
cd .worktree/backport-272645-to-release-23.11
git switch --create backport-272645-to-release-23.11
git cherry-pick -x ab78929669fe1d0216ad39be80f6e8008ce159ee
```
