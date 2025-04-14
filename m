From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpunit: 12.1.0 -> 12.1.2
Date: Mon, 14 Apr 2025 16:04:36 +0000
Message-ID: <398603.c2802195853@nixpkgs.nixlore.dev>
In-Reply-To: <398603@nixpkgs.nixlore.dev>
References: <398603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398603#issuecomment-2802195853
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-398603-to-release-24.11 origin/release-24.11
cd .worktree/backport-398603-to-release-24.11
git switch --create backport-398603-to-release-24.11
git cherry-pick -x 78632b7e35a3b9591c2963eb97c055691ded81c6
```
