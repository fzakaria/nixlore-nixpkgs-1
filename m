From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpunit: 11.5.1 -> 11.5.2
Date: Sat, 28 Dec 2024 16:41:46 +0000
Message-ID: <368840.c2564376898@nixpkgs.nixlore.dev>
In-Reply-To: <368840@nixpkgs.nixlore.dev>
References: <368840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368840#issuecomment-2564376898
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-368840-to-release-24.11 origin/release-24.11
cd .worktree/backport-368840-to-release-24.11
git switch --create backport-368840-to-release-24.11
git cherry-pick -x 7f6c88d5ad777bbcd501e9283f0e6711382dc7bb
```
