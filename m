From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nvidia-container-toolkit: allow to provide CSV files
Date: Wed, 28 May 2025 15:14:11 +0000
Message-ID: <401840.c2916721567@nixpkgs.nixlore.dev>
In-Reply-To: <401840@nixpkgs.nixlore.dev>
References: <401840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401840#issuecomment-2916721567
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-401840-to-release-24.11 origin/release-24.11
cd .worktree/backport-401840-to-release-24.11
git switch --create backport-401840-to-release-24.11
git cherry-pick -x 1948ad4bb5aa16054e07cbfd0b585bd58763965b
```
