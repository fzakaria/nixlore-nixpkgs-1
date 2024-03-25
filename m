From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_zulip:_5.10.5_=E2=86=92_5.11.0?=
Date: Mon, 25 Mar 2024 10:06:14 +0000
Message-ID: <298292.c2017638261@nixpkgs.nixlore.dev>
In-Reply-To: <298292@nixpkgs.nixlore.dev>
References: <298292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298292#issuecomment-2017638261
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-298292-to-release-23.11 origin/release-23.11
cd .worktree/backport-298292-to-release-23.11
git switch --create backport-298292-to-release-23.11
git cherry-pick -x 187c8cd37ca3e785d9991bff0a6776cb8db0cdbc
```
