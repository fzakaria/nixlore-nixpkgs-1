From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shortwave: 4.0.1 -> 5.0.0
Date: Fri, 14 Feb 2025 01:27:52 +0000
Message-ID: <381097.c2658055321@nixpkgs.nixlore.dev>
In-Reply-To: <381097@nixpkgs.nixlore.dev>
References: <381097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381097#issuecomment-2658055321
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-381097-to-release-24.11 origin/release-24.11
cd .worktree/backport-381097-to-release-24.11
git switch --create backport-381097-to-release-24.11
git cherry-pick -x c42dcff29920de2355fb5bce58a14cd4935fba08
```
