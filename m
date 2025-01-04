From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shadps4: 0.4.0-unstable-2024-12-23 > 0.5.0-unstable-2025-01-02
Date: Sat, 04 Jan 2025 10:40:26 +0000
Message-ID: <369750.c2571234108@nixpkgs.nixlore.dev>
In-Reply-To: <369750@nixpkgs.nixlore.dev>
References: <369750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369750#issuecomment-2571234108
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-369750-to-release-24.11 origin/release-24.11
cd .worktree/backport-369750-to-release-24.11
git switch --create backport-369750-to-release-24.11
git cherry-pick -x f0b18d819b7c292184207ed64a3926b41e7c2ce0 676d6e036432d10b9e9870be02a4335197d297fa
```
