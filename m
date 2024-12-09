From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] matomo_5: 5.1.1 -> 5.1.2
Date: Mon, 09 Dec 2024 22:08:50 +0000
Message-ID: <363621.c2529629906@nixpkgs.nixlore.dev>
In-Reply-To: <363621@nixpkgs.nixlore.dev>
References: <363621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363621#issuecomment-2529629906
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-363621-to-release-24.05 origin/release-24.05
cd .worktree/backport-363621-to-release-24.05
git switch --create backport-363621-to-release-24.05
git cherry-pick -x 6b1f76fc14b0417f833e257f04ccb2df60baa95e 0b83ab49d58c8df90260f9a6b465f93b8f61ea4f 00553f86fd2ed1d4d6a22be53f659fc15da06eaa f41c166f0190a06d617b8be64beefd1938864d3a
```
