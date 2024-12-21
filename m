From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.galario: fix build
Date: Sat, 21 Dec 2024 06:00:31 +0000
Message-ID: <363044.c2558013667@nixpkgs.nixlore.dev>
In-Reply-To: <363044@nixpkgs.nixlore.dev>
References: <363044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363044#issuecomment-2558013667
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-363044-to-release-24.11 origin/release-24.11
cd .worktree/backport-363044-to-release-24.11
git switch --create backport-363044-to-release-24.11
git cherry-pick -x 7946d711304e82baa1077687ead8b63cdb51320f 045655252364935ab1db76d177c46619c7016bb1
```
