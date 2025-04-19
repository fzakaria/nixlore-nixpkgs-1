From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ejabberd:_25.03_=E2=86=92_25.04?=
Date: Sat, 19 Apr 2025 13:14:07 +0000
Message-ID: <399298.c2816702721@nixpkgs.nixlore.dev>
In-Reply-To: <399298@nixpkgs.nixlore.dev>
References: <399298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399298#issuecomment-2816702721
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-399298-to-release-24.11 origin/release-24.11
cd .worktree/backport-399298-to-release-24.11
git switch --create backport-399298-to-release-24.11
git cherry-pick -x 86d6f144bb676c21537582ccc3891cead900293d
```
