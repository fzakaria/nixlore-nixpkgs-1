From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] garage_2: init at 2.0.0, move tests to runTest
Date: Sun, 22 Jun 2025 20:16:16 +0000
Message-ID: <417549.c2994426496@nixpkgs.nixlore.dev>
In-Reply-To: <417549@nixpkgs.nixlore.dev>
References: <417549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417549#issuecomment-2994426496
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-417549-to-release-25.05 origin/release-25.05
cd .worktree/backport-417549-to-release-25.05
git switch --create backport-417549-to-release-25.05
git cherry-pick -x 722607472ac41cb62e4aa15df0e96fba9a7df5ec b9700f766a10803c28e12009f768df565898aa67
```
