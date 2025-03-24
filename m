From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.ec2-metadata: init at 2.14.0
Date: Mon, 24 Mar 2025 17:27:40 +0000
Message-ID: <391937.c2748889496@nixpkgs.nixlore.dev>
In-Reply-To: <391937@nixpkgs.nixlore.dev>
References: <391937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391937#issuecomment-2748889496
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-391937-to-release-24.11 origin/release-24.11
cd .worktree/backport-391937-to-release-24.11
git switch --create backport-391937-to-release-24.11
git cherry-pick -x 59d1a60098be5b00e278b70d36c08205e8001eda
```
