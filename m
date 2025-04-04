From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker: 27.3.1 -> 27.4.0
Date: Fri, 04 Apr 2025 15:01:27 +0000
Message-ID: <364247.c2778990880@nixpkgs.nixlore.dev>
In-Reply-To: <364247@nixpkgs.nixlore.dev>
References: <364247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364247#issuecomment-2778990880
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-364247-to-release-24.11 origin/release-24.11
cd .worktree/backport-364247-to-release-24.11
git switch --create backport-364247-to-release-24.11
git cherry-pick -x 8befa299345079229504fb9a707ef583844dd71a
```
