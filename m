From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages_*: fix old llvm and lldb builds on Darwin
Date: Mon, 27 May 2024 19:44:51 +0000
Message-ID: <270007.c2133981826@nixpkgs.nixlore.dev>
In-Reply-To: <270007@nixpkgs.nixlore.dev>
References: <270007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270007#issuecomment-2133981826
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-270007-to-release-23.11 origin/release-23.11
cd .worktree/backport-270007-to-release-23.11
git switch --create backport-270007-to-release-23.11
git cherry-pick -x 856eb81d1f9d60c82567f3ed73f3bd637b28e6b8 cc2d0f04db141124215b199b67b0f6008a64d86f
```
