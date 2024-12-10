From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-temp: 0.2.22 -> 0.3.0
Date: Tue, 10 Dec 2024 12:10:34 +0000
Message-ID: <362635.c2531463263@nixpkgs.nixlore.dev>
In-Reply-To: <362635@nixpkgs.nixlore.dev>
References: <362635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362635#issuecomment-2531463263
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-362635-to-release-24.05 origin/release-24.05
cd .worktree/backport-362635-to-release-24.05
git switch --create backport-362635-to-release-24.05
git cherry-pick -x ecbf38cf9a27da6ca2a3eacb579f1090fe3dc312
```
