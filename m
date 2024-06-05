From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] payloadsallthethings: init at 3.0-unstable-2024-01-21
Date: Wed, 05 Jun 2024 20:18:37 +0000
Message-ID: <283621.c2150895610@nixpkgs.nixlore.dev>
In-Reply-To: <283621@nixpkgs.nixlore.dev>
References: <283621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283621#issuecomment-2150895610
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-283621-to-release-23.11 origin/release-23.11
cd .worktree/backport-283621-to-release-23.11
git switch --create backport-283621-to-release-23.11
git cherry-pick -x 8adaa32ad38d2c7239225c4a56ad3944234be4d1
```
