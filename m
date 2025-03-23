From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpPackages.php-codesniffer: 3.11.3 -> 3.12.0
Date: Sun, 23 Mar 2025 21:53:06 +0000
Message-ID: <392526.c2746484485@nixpkgs.nixlore.dev>
In-Reply-To: <392526@nixpkgs.nixlore.dev>
References: <392526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392526#issuecomment-2746484485
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-392526-to-release-24.11 origin/release-24.11
cd .worktree/backport-392526-to-release-24.11
git switch --create backport-392526-to-release-24.11
git cherry-pick -x 996686c09b30f145c8380e3b665daf96f38b863b
```
