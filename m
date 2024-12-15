From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ecapture: 0.8.10 -> 0.9.0
Date: Sun, 15 Dec 2024 12:34:11 +0000
Message-ID: <361082.c2543856309@nixpkgs.nixlore.dev>
In-Reply-To: <361082@nixpkgs.nixlore.dev>
References: <361082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361082#issuecomment-2543856309
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-361082-to-release-24.11 origin/release-24.11
cd .worktree/backport-361082-to-release-24.11
git switch --create backport-361082-to-release-24.11
git cherry-pick -x c282dc3fc858f8eade90dd44d0cc82c7293b6f60
```
