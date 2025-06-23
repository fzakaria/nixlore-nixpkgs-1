From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] omnom: 0.3.0 -> 0.4.0; nixos/omnom: fix module
Date: Mon, 23 Jun 2025 06:49:10 +0000
Message-ID: <409314.c2995153384@nixpkgs.nixlore.dev>
In-Reply-To: <409314@nixpkgs.nixlore.dev>
References: <409314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409314#issuecomment-2995153384
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-409314-to-release-25.05 origin/release-25.05
cd .worktree/backport-409314-to-release-25.05
git switch --create backport-409314-to-release-25.05
git cherry-pick -x 19c1b4250cdca84b18e66187e9e567c2729c5a5e 56c4e8b5b5754d96cfd81b858fd6abc9eb19c484 8c9edecd5df313613f05e0d708d2e5670c326d52
```
