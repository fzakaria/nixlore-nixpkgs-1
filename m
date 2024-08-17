From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: Rename android `sdkVer` and `ndkVer`
Date: Sat, 17 Aug 2024 16:23:12 +0000
Message-ID: <329964.c2294904841@nixpkgs.nixlore.dev>
In-Reply-To: <329964@nixpkgs.nixlore.dev>
References: <329964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329964#issuecomment-2294904841
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-329964-to-release-24.05 origin/release-24.05
cd .worktree/backport-329964-to-release-24.05
git switch --create backport-329964-to-release-24.05
git cherry-pick -x 1144d46f9510b8c31d0195e8049caa0df3eb3fec 35e5943d69e0bfd7d3f265bf91f27b3c32b41d1b
```
