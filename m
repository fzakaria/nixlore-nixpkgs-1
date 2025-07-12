From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] postfix-tlspol: 1.8.11 -> 1.8.12
Date: Sat, 12 Jul 2025 18:59:07 +0000
Message-ID: <424199.c3065965908@nixpkgs.nixlore.dev>
In-Reply-To: <424199@nixpkgs.nixlore.dev>
References: <424199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424199#issuecomment-3065965908
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-424199-to-release-25.05 origin/release-25.05
cd .worktree/backport-424199-to-release-25.05
git switch --create backport-424199-to-release-25.05
git cherry-pick -x a18cef075407d5b9e9539e359294a8250806991c b2019639511ac305f6d79eeab74e41d76028a402 e6445e42fa4e24b9a2d4657cb2b0a2ac15a3d01c
```
