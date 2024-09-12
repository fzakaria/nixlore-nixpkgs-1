From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux_xanmod, linux_xanmod_latest: 2024-09-08
Date: Thu, 12 Sep 2024 23:09:49 +0000
Message-ID: <340912.c2347390423@nixpkgs.nixlore.dev>
In-Reply-To: <340912@nixpkgs.nixlore.dev>
References: <340912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340912#issuecomment-2347390423
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-340912-to-release-24.05 origin/release-24.05
cd .worktree/backport-340912-to-release-24.05
git switch --create backport-340912-to-release-24.05
git cherry-pick -x 55f090dee003f40842326bad27fac66185efc1d6 7f5b5f2eba7732c36a80d93d73b2154003dd5306
```
