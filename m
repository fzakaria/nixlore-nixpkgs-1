From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glab: 1.50.0 -> 1.51.0; add nix-update-script
Date: Sat, 21 Dec 2024 12:05:14 +0000
Message-ID: <366874.c2558097278@nixpkgs.nixlore.dev>
In-Reply-To: <366874@nixpkgs.nixlore.dev>
References: <366874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366874#issuecomment-2558097278
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-366874-to-release-24.11 origin/release-24.11
cd .worktree/backport-366874-to-release-24.11
git switch --create backport-366874-to-release-24.11
git cherry-pick -x a597f4ffe151a7514f103fab2313b7c6fc220956 115df1c2cf0f7ada4bbf0311fc452975df69b113
```
