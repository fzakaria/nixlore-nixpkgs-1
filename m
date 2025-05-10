From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/editorconfig: drop and move to treefmt
Date: Sat, 10 May 2025 07:09:51 +0000
Message-ID: <405684.c2868568612@nixpkgs.nixlore.dev>
In-Reply-To: <405684@nixpkgs.nixlore.dev>
References: <405684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405684#issuecomment-2868568612
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-405684-to-release-24.11 origin/release-24.11
cd .worktree/backport-405684-to-release-24.11
git switch --create backport-405684-to-release-24.11
git cherry-pick -x ba4fe10465e752d701e44bb8c5a8fc670b3845a1 1cb7a384e022733ba8c1387a9aef9ad382c86394
```
