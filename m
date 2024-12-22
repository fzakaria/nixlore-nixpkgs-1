From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nickel: 1.9.0 -> 1.9.1
Date: Sun, 22 Dec 2024 08:28:32 +0000
Message-ID: <367180.c2558375921@nixpkgs.nixlore.dev>
In-Reply-To: <367180@nixpkgs.nixlore.dev>
References: <367180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367180#issuecomment-2558375921
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-367180-to-release-24.05 origin/release-24.05
cd .worktree/backport-367180-to-release-24.05
git switch --create backport-367180-to-release-24.05
git cherry-pick -x 00855294f2a12fb8a8ee97193643cf01c8d2c32d
```
