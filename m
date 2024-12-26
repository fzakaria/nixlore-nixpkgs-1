From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs_23: 23.2.0 -> 23.5.0
Date: Thu, 26 Dec 2024 00:35:50 +0000
Message-ID: <357699.c2562040582@nixpkgs.nixlore.dev>
In-Reply-To: <357699@nixpkgs.nixlore.dev>
References: <357699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357699#issuecomment-2562040582
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-357699-to-release-24.11 origin/release-24.11
cd .worktree/backport-357699-to-release-24.11
git switch --create backport-357699-to-release-24.11
git cherry-pick -x 2b8df7696923fa204511df546be1256a8b9cfa1f
```
