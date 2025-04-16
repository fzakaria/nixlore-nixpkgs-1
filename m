From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] heroic: take NIXOS_OZONE_WL into account
Date: Wed, 16 Apr 2025 02:37:14 +0000
Message-ID: <398931.c2808062870@nixpkgs.nixlore.dev>
In-Reply-To: <398931@nixpkgs.nixlore.dev>
References: <398931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398931#issuecomment-2808062870
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-398931-to-release-24.11 origin/release-24.11
cd .worktree/backport-398931-to-release-24.11
git switch --create backport-398931-to-release-24.11
git cherry-pick -x 62b317109d94f6b318cb498d432c5b7dd68b75c6
```
