From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib tests: Add system parameter
Date: Wed, 18 Dec 2024 11:46:19 +0000
Message-ID: <291936.c2551113910@nixpkgs.nixlore.dev>
In-Reply-To: <291936@nixpkgs.nixlore.dev>
References: <291936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291936#issuecomment-2551113910
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-291936-to-release-24.11 origin/release-24.11
cd .worktree/backport-291936-to-release-24.11
git switch --create backport-291936-to-release-24.11
git cherry-pick -x efd4a649fe39a4156bf31af24028770e02c94fb5
```
