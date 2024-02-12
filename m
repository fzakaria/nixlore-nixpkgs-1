From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_liquidctl:_fix_test_for_pillow_=E2=89=A5_10.2.0?=
Date: Mon, 12 Feb 2024 16:14:43 +0000
Message-ID: <288085.c1939036331@nixpkgs.nixlore.dev>
In-Reply-To: <288085@nixpkgs.nixlore.dev>
References: <288085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288085#issuecomment-1939036331
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-288085-to-release-23.11 origin/release-23.11
cd .worktree/backport-288085-to-release-23.11
git switch --create backport-288085-to-release-23.11
git cherry-pick -x b586e93eac91d7feb416cda8c59b735ba2ae47b2 0aa480f30ac192ab4bb41c0507e05a82f73fc278
```
