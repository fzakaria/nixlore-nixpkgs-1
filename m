From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] halloy: 2024.14 -> 2025.1
Date: Sun, 09 Feb 2025 01:58:47 +0000
Message-ID: <378983.c2646023303@nixpkgs.nixlore.dev>
In-Reply-To: <378983@nixpkgs.nixlore.dev>
References: <378983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378983#issuecomment-2646023303
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-378983-to-release-24.11 origin/release-24.11
cd .worktree/backport-378983-to-release-24.11
git switch --create backport-378983-to-release-24.11
git cherry-pick -x f3707363dfc7323f12e2c1e72b05a804afcf9443
```
