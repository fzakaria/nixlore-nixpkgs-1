From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkpasswd: fix build with clang
Date: Fri, 01 Mar 2024 11:03:20 +0000
Message-ID: <265824.c1972983129@nixpkgs.nixlore.dev>
In-Reply-To: <265824@nixpkgs.nixlore.dev>
References: <265824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265824#issuecomment-1972983129
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-265824-to-release-23.11 origin/release-23.11
cd .worktree/backport-265824-to-release-23.11
git switch --create backport-265824-to-release-23.11
git cherry-pick -x 307ef68a01a6c2cc6ab932ef765a2909743130a3
```
