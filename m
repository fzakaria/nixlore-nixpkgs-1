From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libblake3: 1.8.0 -> 1.8.2 (fixed nix build)
Date: Wed, 23 Apr 2025 16:05:01 +0000
Message-ID: <401156.c2824808384@nixpkgs.nixlore.dev>
In-Reply-To: <401156@nixpkgs.nixlore.dev>
References: <401156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401156#issuecomment-2824808384
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-401156-to-release-24.11 origin/release-24.11
cd .worktree/backport-401156-to-release-24.11
git switch --create backport-401156-to-release-24.11
git cherry-pick -x e4c1dd71baf134ab416015ff675d55a03c9fdc80
```
