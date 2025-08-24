From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netbird-dashboard: 2.9.0 -> 2.12.0
Date: Sun, 24 Aug 2025 03:44:29 +0000
Message-ID: <403844.c3217725203@nixpkgs.nixlore.dev>
In-Reply-To: <403844@nixpkgs.nixlore.dev>
References: <403844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403844#issuecomment-3217725203
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-403844-to-release-25.05 origin/release-25.05
cd .worktree/backport-403844-to-release-25.05
git switch --create backport-403844-to-release-25.05
git cherry-pick -x 1a1030a04bcf55221eb186cd159b4f5b9b870869
```
