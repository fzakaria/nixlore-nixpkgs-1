From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] miniserve: 0.28.0 -> 0.29.0, modernize, adopt
Date: Tue, 15 Jul 2025 13:55:18 +0000
Message-ID: <412193.c3073702913@nixpkgs.nixlore.dev>
In-Reply-To: <412193@nixpkgs.nixlore.dev>
References: <412193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412193#issuecomment-3073702913
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-412193-to-release-25.05 origin/release-25.05
cd .worktree/backport-412193-to-release-25.05
git switch --create backport-412193-to-release-25.05
git cherry-pick -x ecb9bc83b2987d9a8382df8842662a47d619e738 9d88cb90f604908751bf05e059c1f90d6ad0dc8e f31bcc275d301e67062b07c43b5bb0793204bc81 d4f2f43e48137eae7e24500b6b80b6e1a1a8a5a4 5058f4a040ee547c16e2f24fc63998ef60adbba5 529d5138d6b582c7530b864ea4e9efecaf669079
```
