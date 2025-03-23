From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/manual-nixos-v2: fix upload action
Date: Sun, 23 Mar 2025 12:18:24 +0000
Message-ID: <392360.c2746180478@nixpkgs.nixlore.dev>
In-Reply-To: <392360@nixpkgs.nixlore.dev>
References: <392360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392360#issuecomment-2746180478
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-392360-to-release-24.11 origin/release-24.11
cd .worktree/backport-392360-to-release-24.11
git switch --create backport-392360-to-release-24.11
git cherry-pick -x bcd2438f2e0782b40c0416403ef0ecd615017b36 395137abb201062f030f92d1efaeb540b561696d
```
