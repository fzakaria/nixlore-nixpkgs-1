From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: use `finalAttrs` pattern on a subset of packages
Date: Sun, 25 May 2025 08:58:14 +0000
Message-ID: <410016.c2907702708@nixpkgs.nixlore.dev>
In-Reply-To: <410016@nixpkgs.nixlore.dev>
References: <410016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410016#issuecomment-2907702708
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-410016-to-release-25.05 origin/release-25.05
cd .worktree/backport-410016-to-release-25.05
git switch --create backport-410016-to-release-25.05
git cherry-pick -x d0a438a3bdc2a2ab7129bb331516f6b8366ffbbc
```
