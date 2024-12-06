From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eza: 0.20.10 -> 0.20.11
Date: Fri, 06 Dec 2024 04:07:13 +0000
Message-ID: <362043.c2522078309@nixpkgs.nixlore.dev>
In-Reply-To: <362043@nixpkgs.nixlore.dev>
References: <362043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362043#issuecomment-2522078309
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-362043-to-release-24.11 origin/release-24.11
cd .worktree/backport-362043-to-release-24.11
git switch --create backport-362043-to-release-24.11
git cherry-pick -x df46eade405436c869dd0947b9366a77e7238192
```
