From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove uneccessary uses of dotnetCorePackages.combinePackages
Date: Thu, 12 Dec 2024 22:08:07 +0000
Message-ID: <362431.c2540108726@nixpkgs.nixlore.dev>
In-Reply-To: <362431@nixpkgs.nixlore.dev>
References: <362431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362431#issuecomment-2540108726
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-362431-to-release-24.11 origin/release-24.11
cd .worktree/backport-362431-to-release-24.11
git switch --create backport-362431-to-release-24.11
git cherry-pick -x 5b4d838e436555283587526f891ebee4ff97d6c0
```
