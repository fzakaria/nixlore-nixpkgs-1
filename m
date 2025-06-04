From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github-runner: 2.323.0 -> 2.324.0
Date: Wed, 04 Jun 2025 13:28:23 +0000
Message-ID: <409719.c2940049862@nixpkgs.nixlore.dev>
In-Reply-To: <409719@nixpkgs.nixlore.dev>
References: <409719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409719#issuecomment-2940049862
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-409719-to-release-25.05 origin/release-25.05
cd .worktree/backport-409719-to-release-25.05
git switch --create backport-409719-to-release-25.05
git cherry-pick -x 7635ef69d844654aa9f5b12c31079b169855dbb8
```
