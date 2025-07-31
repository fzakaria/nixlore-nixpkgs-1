From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: Add support for bootstrapping ppc64-elfv1
Date: Thu, 31 Jul 2025 10:59:24 +0000
Message-ID: <422749.c3139477124@nixpkgs.nixlore.dev>
In-Reply-To: <422749@nixpkgs.nixlore.dev>
References: <422749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422749#issuecomment-3139477124
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-422749-to-release-25.05 origin/release-25.05
cd .worktree/backport-422749-to-release-25.05
git switch --create backport-422749-to-release-25.05
git cherry-pick -x 76c4ca93f42236f3e386416e92f70a02072bdca7
```
