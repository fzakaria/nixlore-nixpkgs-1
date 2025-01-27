From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dafny: 4.7.0 -> 4.8.0
Date: Mon, 27 Jan 2025 20:30:14 +0000
Message-ID: <340877.c2616826509@nixpkgs.nixlore.dev>
In-Reply-To: <340877@nixpkgs.nixlore.dev>
References: <340877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340877#issuecomment-2616826509
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-340877-to-release-24.11 origin/release-24.11
cd .worktree/backport-340877-to-release-24.11
git switch --create backport-340877-to-release-24.11
git cherry-pick -x 0cf9d699790b8b03f319b85b5a2bb552f1c23776
```
