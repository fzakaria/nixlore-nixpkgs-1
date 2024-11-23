From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] waveterm: fix hash mismatch
Date: Sat, 23 Nov 2024 13:24:54 +0000
Message-ID: <357157.c2495479124@nixpkgs.nixlore.dev>
In-Reply-To: <357157@nixpkgs.nixlore.dev>
References: <357157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357157#issuecomment-2495479124
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-357157-to-release-24.11 origin/release-24.11
cd .worktree/backport-357157-to-release-24.11
git switch --create backport-357157-to-release-24.11
git cherry-pick -x bbedfbd065aaf48ae1a709010682e50aba56cefa ae6bb83a839b8cc688e4a1effe2c84519afd3a20 63f748d12ab50fd8fcef5e06e18450ef72ff64ee
```
