From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] television: 0.10.2 -> 0.10.4
Date: Sat, 08 Feb 2025 20:26:34 +0000
Message-ID: <379761.c2645929626@nixpkgs.nixlore.dev>
In-Reply-To: <379761@nixpkgs.nixlore.dev>
References: <379761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379761#issuecomment-2645929626
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-379761-to-release-24.11 origin/release-24.11
cd .worktree/backport-379761-to-release-24.11
git switch --create backport-379761-to-release-24.11
git cherry-pick -x 05e45b5131a468fe238ca35dff68941525c918e7
```
