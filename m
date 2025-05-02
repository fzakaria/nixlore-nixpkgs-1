From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefox-unwrapped: 138.0 -> 138.0.1
Date: Fri, 02 May 2025 03:45:05 +0000
Message-ID: <403485.c2846246453@nixpkgs.nixlore.dev>
In-Reply-To: <403485@nixpkgs.nixlore.dev>
References: <403485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403485#issuecomment-2846246453
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-403485-to-release-24.11 origin/release-24.11
cd .worktree/backport-403485-to-release-24.11
git switch --create backport-403485-to-release-24.11
git cherry-pick -x 7ad82689c766be00c473efcf3d36063f59c5cf84 da11280eac0f76465332c1e4c616e4ec28015e11
```
