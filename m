From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] raycast: 1.88.4 -> 1.89.0
Date: Thu, 16 Jan 2025 15:30:22 +0000
Message-ID: <374320.c2596035861@nixpkgs.nixlore.dev>
In-Reply-To: <374320@nixpkgs.nixlore.dev>
References: <374320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374320#issuecomment-2596035861
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-374320-to-release-24.11 origin/release-24.11
cd .worktree/backport-374320-to-release-24.11
git switch --create backport-374320-to-release-24.11
git cherry-pick -x c8ba1d6fa042515d2f26bdf03fea613c6c7dcca9
```
