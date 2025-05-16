From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flake-checker: 0.2.4 -> 0.2.5
Date: Fri, 16 May 2025 15:09:34 +0000
Message-ID: <406846.c2887000935@nixpkgs.nixlore.dev>
In-Reply-To: <406846@nixpkgs.nixlore.dev>
References: <406846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406846#issuecomment-2887000935
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-406846-to-release-24.11 origin/release-24.11
cd .worktree/backport-406846-to-release-24.11
git switch --create backport-406846-to-release-24.11
git cherry-pick -x 3b5ac7c56166e1c4500807fb9cbd3feec7f83b0a
```
