From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lib/make-squashfs: set root mode to 0755
Date: Sun, 08 Dec 2024 18:22:46 +0000
Message-ID: <363247.c2526305516@nixpkgs.nixlore.dev>
In-Reply-To: <363247@nixpkgs.nixlore.dev>
References: <363247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363247#issuecomment-2526305516
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-363247-to-release-24.05 origin/release-24.05
cd .worktree/backport-363247-to-release-24.05
git switch --create backport-363247-to-release-24.05
git cherry-pick -x da18b9bc79a0c5a82c11fe303f35db4b38013e6e
```
