From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wlvncc: 0-unstable-2025-04-20 -> 0-unstable-2025-07-07
Date: Mon, 14 Jul 2025 10:29:22 +0000
Message-ID: <424405.c3068865574@nixpkgs.nixlore.dev>
In-Reply-To: <424405@nixpkgs.nixlore.dev>
References: <424405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424405#issuecomment-3068865574
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-424405-to-release-25.05 origin/release-25.05
cd .worktree/backport-424405-to-release-25.05
git switch --create backport-424405-to-release-25.05
git cherry-pick -x a143f72199562a060730d34dbf84ea9b5ec78220
```
