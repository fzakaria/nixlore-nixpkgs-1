From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sydbox: 3.32.2 -> 3.32.3
Date: Sun, 23 Feb 2025 01:21:11 +0000
Message-ID: <384274.c2676488715@nixpkgs.nixlore.dev>
In-Reply-To: <384274@nixpkgs.nixlore.dev>
References: <384274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384274#issuecomment-2676488715
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-384274-to-release-24.11 origin/release-24.11
cd .worktree/backport-384274-to-release-24.11
git switch --create backport-384274-to-release-24.11
git cherry-pick -x 5e7818e81d83dbc6113db0c8904c96e7bed590c8
```
