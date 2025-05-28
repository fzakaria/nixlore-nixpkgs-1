From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/mediagoblin: fix gmg argument parsing and media reprocessing
Date: Wed, 28 May 2025 14:14:55 +0000
Message-ID: <362655.c2916518969@nixpkgs.nixlore.dev>
In-Reply-To: <362655@nixpkgs.nixlore.dev>
References: <362655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362655#issuecomment-2916518969
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-362655-to-release-24.11 origin/release-24.11
cd .worktree/backport-362655-to-release-24.11
git switch --create backport-362655-to-release-24.11
git cherry-pick -x dd63ca898e0d0a3780a830a71242b29d7c7baea9 81d2a488e6f8a4f9cfb99c7fc261afdf5f77da32
```
