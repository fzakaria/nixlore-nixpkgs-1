From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpPackages.grumphp: 2.11.0 -> 2.12.0
Date: Sun, 23 Mar 2025 22:10:41 +0000
Message-ID: <392532.c2746507115@nixpkgs.nixlore.dev>
In-Reply-To: <392532@nixpkgs.nixlore.dev>
References: <392532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392532#issuecomment-2746507115
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-392532-to-release-24.11 origin/release-24.11
cd .worktree/backport-392532-to-release-24.11
git switch --create backport-392532-to-release-24.11
git cherry-pick -x 74256487effba7f54fba6328c960c46091b96ad3
```
