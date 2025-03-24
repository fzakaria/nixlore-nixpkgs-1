From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pixelfed: 0.12.4 -> 0.12.5
Date: Mon, 24 Mar 2025 16:52:14 +0000
Message-ID: <392752.c2748789863@nixpkgs.nixlore.dev>
In-Reply-To: <392752@nixpkgs.nixlore.dev>
References: <392752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392752#issuecomment-2748789863
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-392752-to-release-24.11 origin/release-24.11
cd .worktree/backport-392752-to-release-24.11
git switch --create backport-392752-to-release-24.11
git cherry-pick -x 29e71711d319860080f75abf0c4e949f62ac06ff 21e5db955858e4b58ef85e1cdfe33b2522ee1528
```
