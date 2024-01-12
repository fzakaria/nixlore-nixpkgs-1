From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix tarball job after Nix 2.19
Date: Fri, 12 Jan 2024 10:55:28 +0000
Message-ID: <280450.c1888877897@nixpkgs.nixlore.dev>
In-Reply-To: <280450@nixpkgs.nixlore.dev>
References: <280450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280450#issuecomment-1888877897
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-280450-to-release-23.11 origin/release-23.11
cd .worktree/backport-280450-to-release-23.11
git switch --create backport-280450-to-release-23.11
git cherry-pick -x 8ef54ae956f2d82475700c362583531ed4014d4e cc2a3d3904b56eda92c3e500b59010d5c5ec749a
```
