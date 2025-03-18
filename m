From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] heisenbridge: 1.15.0 -> 1.15.2
Date: Tue, 18 Mar 2025 18:23:33 +0000
Message-ID: <391009.c2734321981@nixpkgs.nixlore.dev>
In-Reply-To: <391009@nixpkgs.nixlore.dev>
References: <391009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391009#issuecomment-2734321981
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-391009-to-release-24.11 origin/release-24.11
cd .worktree/backport-391009-to-release-24.11
git switch --create backport-391009-to-release-24.11
git cherry-pick -x 6e8d3ae6bfa4e3d12ba212837425f4dd2584b422
```
