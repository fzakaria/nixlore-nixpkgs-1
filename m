From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.hg-git: 1.0.3 -> 1.1.0
Date: Sun, 18 Feb 2024 19:40:05 +0000
Message-ID: <280948.c1951425511@nixpkgs.nixlore.dev>
In-Reply-To: <280948@nixpkgs.nixlore.dev>
References: <280948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280948#issuecomment-1951425511
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-280948-to-release-23.11 origin/release-23.11
cd .worktree/backport-280948-to-release-23.11
git switch --create backport-280948-to-release-23.11
git cherry-pick -x 0348f74f6afa6d823281587ba2766f2642af5277
```
