From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gh-gei: 1.9.0 -> 1.11.0
Date: Sat, 21 Dec 2024 09:59:40 +0000
Message-ID: <366482.c2558070297@nixpkgs.nixlore.dev>
In-Reply-To: <366482@nixpkgs.nixlore.dev>
References: <366482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366482#issuecomment-2558070297
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-366482-to-release-24.11 origin/release-24.11
cd .worktree/backport-366482-to-release-24.11
git switch --create backport-366482-to-release-24.11
git cherry-pick -x d1b63e603c1b2aa288770c3a9085d1fe9df726bb
```
