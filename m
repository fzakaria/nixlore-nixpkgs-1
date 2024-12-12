From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] just: 1.37.0 -> 1.38.0
Date: Thu, 12 Dec 2024 13:39:31 +0000
Message-ID: <364384.c2538969960@nixpkgs.nixlore.dev>
In-Reply-To: <364384@nixpkgs.nixlore.dev>
References: <364384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364384#issuecomment-2538969960
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-364384-to-release-24.11 origin/release-24.11
cd .worktree/backport-364384-to-release-24.11
git switch --create backport-364384-to-release-24.11
git cherry-pick -x 75710c1de15f90aee7b63c81c26a7005152177b5
```
