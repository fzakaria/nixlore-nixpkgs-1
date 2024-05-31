From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_pythonPackages.shiboken2:_mark_as_broken_on_Pyt?= =?utf-8?q?hon_=E2=89=A5_3.12?=
Date: Fri, 31 May 2024 12:20:14 +0000
Message-ID: <314968.c2141958594@nixpkgs.nixlore.dev>
In-Reply-To: <314968@nixpkgs.nixlore.dev>
References: <314968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314968#issuecomment-2141958594
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-24.05
git worktree add -d .worktree/backport-314968-to-staging-24.05 origin/staging-24.05
cd .worktree/backport-314968-to-staging-24.05
git switch --create backport-314968-to-staging-24.05
git cherry-pick -x 13baded6aeb86c12029544a55d0311a243bd2858
```
