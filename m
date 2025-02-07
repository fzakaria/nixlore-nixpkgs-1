From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cargo-lambda: darwin sandbox fix, move to pkgs/by-name, small refactorings
Date: Fri, 07 Feb 2025 17:45:55 +0000
Message-ID: <379874.c2643593556@nixpkgs.nixlore.dev>
In-Reply-To: <379874@nixpkgs.nixlore.dev>
References: <379874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379874#issuecomment-2643593556
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-379874-to-release-24.11 origin/release-24.11
cd .worktree/backport-379874-to-release-24.11
git switch --create backport-379874-to-release-24.11
git cherry-pick -x cf5ff2a9b1d8ac08f961226a9fbd711044192bcd 7565e40f8e1022722d8d38686bfc8db5a9e57c96 f2018a225f2f517d914e6ebd87f840cced06f933 d512a965fac44cca8dc98d1feb1a494e2793f038 cc11bdd9c68e854122a8533658dbc02c68449762
```
