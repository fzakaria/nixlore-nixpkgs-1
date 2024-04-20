From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_flatpak:_1.14.5_=E2=86=92_1.14.6,_xdg-desktop-p?= =?utf-8?q?ortal:_1.18.3_=E2=86=92_1.18.4?=
Date: Sat, 20 Apr 2024 11:52:50 +0000
Message-ID: <305186.c2067650441@nixpkgs.nixlore.dev>
In-Reply-To: <305186@nixpkgs.nixlore.dev>
References: <305186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305186#issuecomment-2067650441
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-305186-to-release-23.11 origin/release-23.11
cd .worktree/backport-305186-to-release-23.11
git switch --create backport-305186-to-release-23.11
git cherry-pick -x 2d41d30ae571166cf1c2684695ccdea29a1ff4a6 aeeb6baeb8feb414623a361af2c420d62cd6dc37
```
