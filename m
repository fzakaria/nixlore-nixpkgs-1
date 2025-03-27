From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.internetarchive: 5.2.1 -> 5.3.0
Date: Thu, 27 Mar 2025 01:39:25 +0000
Message-ID: <393270.c2756220233@nixpkgs.nixlore.dev>
In-Reply-To: <393270@nixpkgs.nixlore.dev>
References: <393270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393270#issuecomment-2756220233
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-393270-to-release-24.11 origin/release-24.11
cd .worktree/backport-393270-to-release-24.11
git switch --create backport-393270-to-release-24.11
git cherry-pick -x d4bd5e0444b13bcec20e8fcb5d21d4c1945aa4ac
```
