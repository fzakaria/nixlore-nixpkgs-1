From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ci: add keep-sorted workflow; format and sort top-level/python-packages.nix
Date: Mon, 24 Mar 2025 13:56:37 +0000
Message-ID: <391087.c2748221430@nixpkgs.nixlore.dev>
In-Reply-To: <391087@nixpkgs.nixlore.dev>
References: <391087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391087#issuecomment-2748221430
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-391087-to-release-24.11 origin/release-24.11
cd .worktree/backport-391087-to-release-24.11
git switch --create backport-391087-to-release-24.11
git cherry-pick -x 5f6f5e13ae0b6960cbf1be8aeb3d0048285a08d1 cb755af53647e28dd54d576c074ac8de7ad6fc73 60b30dd3164e656eb5ca049064781d14999fc77c 3b0f56da6197c20bbd56132654a9a1a424ddf743 fd14c067813572afc03ddbf7cdedc3eab5a59954
```
