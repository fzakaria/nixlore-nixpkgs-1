From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Kernel updates for 2024-12-27
Date: Fri, 27 Dec 2024 21:40:15 +0000
Message-ID: <368634.c2564048677@nixpkgs.nixlore.dev>
In-Reply-To: <368634@nixpkgs.nixlore.dev>
References: <368634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368634#issuecomment-2564048677
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-368634-to-release-24.05 origin/release-24.05
cd .worktree/backport-368634-to-release-24.05
git switch --create backport-368634-to-release-24.05
git cherry-pick -x a60c2319f95600aa0e8c3deb8b6d380c3056053c 15d17d906602c5ffe27da4d81a0fbe5df3bd7623 3cc672a90ca8c5435fb7599e5c74f28ec9b40052 30a99d46e872611a84745ecd52bc67ab970e58f9
```
