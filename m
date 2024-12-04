From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/netboot: Fix netbootRamdisk build
Date: Wed, 04 Dec 2024 16:03:51 +0000
Message-ID: <331220.c2517877844@nixpkgs.nixlore.dev>
In-Reply-To: <331220@nixpkgs.nixlore.dev>
References: <331220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331220#issuecomment-2517877844
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-331220-to-release-24.11 origin/release-24.11
cd .worktree/backport-331220-to-release-24.11
git switch --create backport-331220-to-release-24.11
git cherry-pick -x 60e499c17cefe0685c9ab42d7c8161c691d44bef
```
