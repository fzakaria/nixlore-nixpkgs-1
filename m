From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-beta-bin-unwrapped: 137.0b6 -> 137.0b10
Date: Fri, 28 Mar 2025 18:36:22 +0000
Message-ID: <393808.c2762144212@nixpkgs.nixlore.dev>
In-Reply-To: <393808@nixpkgs.nixlore.dev>
References: <393808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393808#issuecomment-2762144212
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-393808-to-release-24.11 origin/release-24.11
cd .worktree/backport-393808-to-release-24.11
git switch --create backport-393808-to-release-24.11
git cherry-pick -x f0b89f31fa8bfcf50e48218ed50e8b9f2f6b3c32
```
