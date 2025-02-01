From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgresqlPackages.pgddl: init at 0.29
Date: Sat, 01 Feb 2025 21:37:51 +0000
Message-ID: <377938.c2629125538@nixpkgs.nixlore.dev>
In-Reply-To: <377938@nixpkgs.nixlore.dev>
References: <377938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377938#issuecomment-2629125538
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-377938-to-release-24.11 origin/release-24.11
cd .worktree/backport-377938-to-release-24.11
git switch --create backport-377938-to-release-24.11
git cherry-pick -x 65b3b59f503675f9ece114a6e4676e8da9885e4d 398000e62d2c7883c3e1bf0e25d24def3ad1790c
```
