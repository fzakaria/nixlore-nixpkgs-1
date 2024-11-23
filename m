From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] manifold: 2.5.1-unstable-2024-11-08 -> 3.0.0
Date: Sat, 23 Nov 2024 10:13:38 +0000
Message-ID: <356877.c2495427360@nixpkgs.nixlore.dev>
In-Reply-To: <356877@nixpkgs.nixlore.dev>
References: <356877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356877#issuecomment-2495427360
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-356877-to-release-24.11 origin/release-24.11
cd .worktree/backport-356877-to-release-24.11
git switch --create backport-356877-to-release-24.11
git cherry-pick -x 0571bf83315df2d8870c0782c433b6d54ee1a6cd
```
