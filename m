From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.nvidiaPackages.legacy_(390,470}: patch for linux 6.12
Date: Thu, 16 Jan 2025 15:31:33 +0000
Message-ID: <370339.c2596038831@nixpkgs.nixlore.dev>
In-Reply-To: <370339@nixpkgs.nixlore.dev>
References: <370339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370339#issuecomment-2596038831
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-370339-to-release-24.11 origin/release-24.11
cd .worktree/backport-370339-to-release-24.11
git switch --create backport-370339-to-release-24.11
git cherry-pick -x 980281bd51bdba8c44595b43071d6395cf43eb6c 13c1c5bcfa7c34a695daef07621c202bc6a20a07
```
