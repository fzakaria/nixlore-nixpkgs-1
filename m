From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] broot: 1.44.7 -> 1.45.0
Date: Wed, 19 Mar 2025 18:55:46 +0000
Message-ID: <391299.c2737708940@nixpkgs.nixlore.dev>
In-Reply-To: <391299@nixpkgs.nixlore.dev>
References: <391299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391299#issuecomment-2737708940
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-391299-to-release-24.11 origin/release-24.11
cd .worktree/backport-391299-to-release-24.11
git switch --create backport-391299-to-release-24.11
git cherry-pick -x ed0e5aaf84cdd910bb0164ddcc045506be122f18
```
