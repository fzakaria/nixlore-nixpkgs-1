From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] koboldcpp: revert e62a47c `add (darwinMinVersionHook "10.15")`, 1.80.1 -> 1.80.3
Date: Sun, 29 Dec 2024 08:20:07 +0000
Message-ID: <368702.c2564649969@nixpkgs.nixlore.dev>
In-Reply-To: <368702@nixpkgs.nixlore.dev>
References: <368702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368702#issuecomment-2564649969
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-368702-to-release-24.11 origin/release-24.11
cd .worktree/backport-368702-to-release-24.11
git switch --create backport-368702-to-release-24.11
git cherry-pick -x d92f62ac06b7562afd198491991da269e64a9e1b b814f3f6c3d558a647c12248d88f55951e882cab
```
