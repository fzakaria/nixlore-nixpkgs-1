From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perlPackages.IOTty: Fix RiscV cross-compilation
Date: Sat, 31 May 2025 09:04:41 +0000
Message-ID: <411195.c2924727156@nixpkgs.nixlore.dev>
In-Reply-To: <411195@nixpkgs.nixlore.dev>
References: <411195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411195#issuecomment-2924727156
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-411195-to-release-25.05 origin/release-25.05
cd .worktree/backport-411195-to-release-25.05
git switch --create backport-411195-to-release-25.05
git cherry-pick -x bd69f7fe9807754c696ade4a0b66bd42cec0eef5 a6c6250c61b984bcdade56ed2a63c60d8ca232e5
```
