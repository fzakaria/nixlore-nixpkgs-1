From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312: 3.12.4 -> 3.12.5
Date: Sun, 01 Sep 2024 01:41:12 +0000
Message-ID: <333228.c2323108699@nixpkgs.nixlore.dev>
In-Reply-To: <333228@nixpkgs.nixlore.dev>
References: <333228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333228#issuecomment-2323108699
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-333228-to-release-24.05 origin/release-24.05
cd .worktree/backport-333228-to-release-24.05
git switch --create backport-333228-to-release-24.05
git cherry-pick -x 8878d8afcd31cfdcd363d323cf3dabaed6929845
```
