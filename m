From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uwsgi: 2.0.28 -> 2.0.29
Date: Mon, 28 Apr 2025 11:59:01 +0000
Message-ID: <398044.c2835011009@nixpkgs.nixlore.dev>
In-Reply-To: <398044@nixpkgs.nixlore.dev>
References: <398044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398044#issuecomment-2835011009
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-398044-to-release-24.11 origin/release-24.11
cd .worktree/backport-398044-to-release-24.11
git switch --create backport-398044-to-release-24.11
git cherry-pick -x 4589825627d30dfdfb396e95551d100a2f3555a1
```
