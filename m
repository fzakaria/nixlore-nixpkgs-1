From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_=5F1password-gui:_8.10.23_=E2=86=92_8.10.24,_8.?= =?utf-8?q?10.24-35_=E2=86=92_8.10.26-1?=
Date: Fri, 09 Feb 2024 20:55:16 +0000
Message-ID: <284106.c1936590227@nixpkgs.nixlore.dev>
In-Reply-To: <284106@nixpkgs.nixlore.dev>
References: <284106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284106#issuecomment-1936590227
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-284106-to-release-23.11 origin/release-23.11
cd .worktree/backport-284106-to-release-23.11
git switch --create backport-284106-to-release-23.11
git cherry-pick -x 76ad039bc3afeb2096d58c166b0e7730f0ad45bd
```
