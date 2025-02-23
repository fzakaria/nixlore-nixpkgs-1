From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/victorialogs: init module
Date: Sun, 23 Feb 2025 01:50:18 +0000
Message-ID: <376834.c2676497068@nixpkgs.nixlore.dev>
In-Reply-To: <376834@nixpkgs.nixlore.dev>
References: <376834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376834#issuecomment-2676497068
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-376834-to-release-24.11 origin/release-24.11
cd .worktree/backport-376834-to-release-24.11
git switch --create backport-376834-to-release-24.11
git cherry-pick -x a3827a595e3f6bcdf5a47c6c3558c454bdfaa7f1
```
