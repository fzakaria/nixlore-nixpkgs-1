From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linux_xanmod, linux_xanmod_latest: 2024-08-14
Date: Fri, 16 Aug 2024 12:58:55 +0000
Message-ID: <334679.c2293465957@nixpkgs.nixlore.dev>
In-Reply-To: <334679@nixpkgs.nixlore.dev>
References: <334679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334679#issuecomment-2293465957
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-334679-to-release-24.05 origin/release-24.05
cd .worktree/backport-334679-to-release-24.05
git switch --create backport-334679-to-release-24.05
git cherry-pick -x efc6a51e74762c3d69368ca61157570d34aa16ad bb2010319f05b95617d4a6f11e00dc36e0d9ba27 b901880c37e3e650dba2c2da179817de2b88a7a7
```
