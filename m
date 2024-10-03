From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_mozillavpn:_2.24.0_=E2=86=92_2.24.1,_add_update?= =?utf-8?q?Script?=
Date: Thu, 03 Oct 2024 17:56:51 +0000
Message-ID: <345790.c2392001661@nixpkgs.nixlore.dev>
In-Reply-To: <345790@nixpkgs.nixlore.dev>
References: <345790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345790#issuecomment-2392001661
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-345790-to-release-24.05 origin/release-24.05
cd .worktree/backport-345790-to-release-24.05
git switch --create backport-345790-to-release-24.05
git cherry-pick -x 2b59e8e4a33a309e7789e67dbb55ba0785a580b2 228cd97d9c213347885e497b6bc7bd1d89b21510 93a5b980b835ff5d2588e083f59b8eeff1782c5c
```
