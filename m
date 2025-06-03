From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.manifold3d: 3.1.0 -> 3.1.1
Date: Tue, 03 Jun 2025 13:39:04 +0000
Message-ID: <413064.c2935301220@nixpkgs.nixlore.dev>
In-Reply-To: <413064@nixpkgs.nixlore.dev>
References: <413064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413064#issuecomment-2935301220
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-413064-to-release-25.05 origin/release-25.05
cd .worktree/backport-413064-to-release-25.05
git switch --create backport-413064-to-release-25.05
git cherry-pick -x 78415f13c1e0084cc9c3626f5e5d64da261a41c0 c9dc80f3c97bd860885268a414ae2be2e7c8ff19
```
