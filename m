From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpunit: 12.0.7 -> 12.0.10
Date: Mon, 24 Mar 2025 18:13:21 +0000
Message-ID: <392784.c2749018680@nixpkgs.nixlore.dev>
In-Reply-To: <392784@nixpkgs.nixlore.dev>
References: <392784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392784#issuecomment-2749018680
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-392784-to-release-24.11 origin/release-24.11
cd .worktree/backport-392784-to-release-24.11
git switch --create backport-392784-to-release-24.11
git cherry-pick -x 0ab09920fa857b4b5a1a029d81189b6b671c7027
```
