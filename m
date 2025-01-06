From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.mandown: 1.10.0 -> 1.10.1
Date: Mon, 06 Jan 2025 07:02:02 +0000
Message-ID: <370595.c2572427379@nixpkgs.nixlore.dev>
In-Reply-To: <370595@nixpkgs.nixlore.dev>
References: <370595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370595#issuecomment-2572427379
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-370595-to-release-24.11 origin/release-24.11
cd .worktree/backport-370595-to-release-24.11
git switch --create backport-370595-to-release-24.11
git cherry-pick -x 9c03c328c0ce62a5beadde7734897789bc1b96ac 92afd29cd08342eff244dd4206a79ecd58b5708e
```
