From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_webkitgtk:_2.46.3_=E2=86=92_2.46.4?=
Date: Thu, 28 Nov 2024 20:00:00 +0000
Message-ID: <359662.c2506706460@nixpkgs.nixlore.dev>
In-Reply-To: <359662@nixpkgs.nixlore.dev>
References: <359662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359662#issuecomment-2506706460
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-359662-to-release-24.05 origin/release-24.05
cd .worktree/backport-359662-to-release-24.05
git switch --create backport-359662-to-release-24.05
git cherry-pick -x acd9b02b6dccd71313ff1accbb03994df98cb7d9
```
