From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: migrate from pytestFlagsArray to enabledTestPaths (the trivial ones)
Date: Thu, 12 Jun 2025 16:21:03 +0000
Message-ID: <403112.c2967469592@nixpkgs.nixlore.dev>
In-Reply-To: <403112@nixpkgs.nixlore.dev>
References: <403112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403112#issuecomment-2967469592
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-25.05
git worktree add -d .worktree/backport-403112-to-staging-25.05 origin/staging-25.05
cd .worktree/backport-403112-to-staging-25.05
git switch --create backport-403112-to-staging-25.05
git cherry-pick -x 794f904bf3f6a985fcbd8d3a75d29ac7e84c3a50
```
