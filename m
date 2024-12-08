From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.libselinux: fix build
Date: Sun, 08 Dec 2024 06:23:09 +0000
Message-ID: <359246.c2525442720@nixpkgs.nixlore.dev>
In-Reply-To: <359246@nixpkgs.nixlore.dev>
References: <359246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359246#issuecomment-2525442720
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-24.11
git worktree add -d .worktree/backport-359246-to-staging-24.11 origin/staging-24.11
cd .worktree/backport-359246-to-staging-24.11
git switch --create backport-359246-to-staging-24.11
git cherry-pick -x 84d3903d9a7abe3eb02e21a8726aa1d54b29fb02 949d56977319ba165e6b008545a0d03c02a60773
```
