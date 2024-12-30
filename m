From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] equicord: 1.10.6 -> 1.10.8; add update script
Date: Mon, 30 Dec 2024 06:44:27 +0000
Message-ID: <364064.c2565086344@nixpkgs.nixlore.dev>
In-Reply-To: <364064@nixpkgs.nixlore.dev>
References: <364064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364064#issuecomment-2565086344
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-24.11
git worktree add -d .worktree/backport-364064-to-staging-24.11 origin/staging-24.11
cd .worktree/backport-364064-to-staging-24.11
git switch --create backport-364064-to-staging-24.11
git cherry-pick -x 7cd8111802d989f514ce61ea91151477ef5d134a 930c4ea2d7a9fce9fff266692befabd515ea4069
```
