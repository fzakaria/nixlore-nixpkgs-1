From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-beta-unwrapped: 140.0b2 -> 140.0b3
Date: Sat, 31 May 2025 00:33:04 +0000
Message-ID: <412505.c2923814632@nixpkgs.nixlore.dev>
In-Reply-To: <412505@nixpkgs.nixlore.dev>
References: <412505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412505#issuecomment-2923814632
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-412505-to-release-25.05 origin/release-25.05
cd .worktree/backport-412505-to-release-25.05
git switch --create backport-412505-to-release-25.05
git cherry-pick -x aac0debe621f5e6116da84a7e18f871175e64c9c
```
