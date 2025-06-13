From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/lint: run all the static lints in same workflow
Date: Fri, 13 Jun 2025 09:31:59 +0000
Message-ID: <416365.c2969727617@nixpkgs.nixlore.dev>
In-Reply-To: <416365@nixpkgs.nixlore.dev>
References: <416365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416365#issuecomment-2969727617
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-416365-to-release-25.05 origin/release-25.05
cd .worktree/backport-416365-to-release-25.05
git switch --create backport-416365-to-release-25.05
git cherry-pick -x 7de034555644ba323a89633d69ebbd887ba4dc03
```
