From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edgedb: 6.0.0 -> 6.0.2; switch to fetchCargoVendor
Date: Thu, 12 Dec 2024 21:03:10 +0000
Message-ID: <364125.c2540009456@nixpkgs.nixlore.dev>
In-Reply-To: <364125@nixpkgs.nixlore.dev>
References: <364125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364125#issuecomment-2540009456
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-364125-to-release-24.11 origin/release-24.11
cd .worktree/backport-364125-to-release-24.11
git switch --create backport-364125-to-release-24.11
git cherry-pick -x 98f10eb519c4c85caf76928faf26e28a20e14e26
```
