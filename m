From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] klee: make llvmPackages and uclibc overridable
Date: Mon, 24 Jun 2024 03:04:38 +0000
Message-ID: <304204.c2185499326@nixpkgs.nixlore.dev>
In-Reply-To: <304204@nixpkgs.nixlore.dev>
References: <304204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304204#issuecomment-2185499326
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-304204-to-release-23.11 origin/release-23.11
cd .worktree/backport-304204-to-release-23.11
git switch --create backport-304204-to-release-23.11
git cherry-pick -x 32a6b1ef7a6856e087a2f9ebeeb3ec58d02143cd 0513d66f10602321e83deb6bac570daa7bd69efb bc9fffbb3b62a9894c3bcd49356f09cb02adafd6
```
