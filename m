From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode: 1.100.3 -> 1.101.0
Date: Sun, 15 Jun 2025 17:49:05 +0000
Message-ID: <416429.c2974373161@nixpkgs.nixlore.dev>
In-Reply-To: <416429@nixpkgs.nixlore.dev>
References: <416429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416429#issuecomment-2974373161
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-416429-to-release-25.05 origin/release-25.05
cd .worktree/backport-416429-to-release-25.05
git switch --create backport-416429-to-release-25.05
git cherry-pick -x e7d2705e14eeea512abc6c4ce2470d2d9254a9ed
```
