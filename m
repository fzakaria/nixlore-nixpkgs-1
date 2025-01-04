From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nix-forecast: 0.1.0 -> 0.2.0
Date: Sat, 04 Jan 2025 07:13:48 +0000
Message-ID: <370794.c2570458134@nixpkgs.nixlore.dev>
In-Reply-To: <370794@nixpkgs.nixlore.dev>
References: <370794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370794#issuecomment-2570458134
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-370794-to-release-24.11 origin/release-24.11
cd .worktree/backport-370794-to-release-24.11
git switch --create backport-370794-to-release-24.11
git cherry-pick -x 3c989f13bbd086d5f2310b62a2d0a91333027592 af240f2fd5a2b0aa2398da4618b1515ff46d4ab6 5d3993b95de59a146cd406bf8d58a60d6eac3c07
```
