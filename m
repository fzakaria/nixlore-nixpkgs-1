From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-devedition-unwrapped: 137.0b8 -> 137.0b10
Date: Thu, 03 Apr 2025 04:36:58 +0000
Message-ID: <394822.c2774471319@nixpkgs.nixlore.dev>
In-Reply-To: <394822@nixpkgs.nixlore.dev>
References: <394822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394822#issuecomment-2774471319
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-394822-to-release-24.11 origin/release-24.11
cd .worktree/backport-394822-to-release-24.11
git switch --create backport-394822-to-release-24.11
git cherry-pick -x 9a8535d5741355fbcf024d09f2b185844645ead5
```
