From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-crev: 0.25.11 -> 0.26.2
Date: Wed, 11 Dec 2024 18:19:50 +0000
Message-ID: <362449.c2536797179@nixpkgs.nixlore.dev>
In-Reply-To: <362449@nixpkgs.nixlore.dev>
References: <362449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362449#issuecomment-2536797179
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-362449-to-release-24.05 origin/release-24.05
cd .worktree/backport-362449-to-release-24.05
git switch --create backport-362449-to-release-24.05
git cherry-pick -x 0a0f73bbe90282740b51d9d5e9b2dee86859dc49
```
