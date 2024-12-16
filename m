From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Linux Hardened Kernel Updates 2024-12-14
Date: Mon, 16 Dec 2024 21:28:06 +0000
Message-ID: <365214.c2546833368@nixpkgs.nixlore.dev>
In-Reply-To: <365214@nixpkgs.nixlore.dev>
References: <365214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365214#issuecomment-2546833368
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-365214-to-release-24.05 origin/release-24.05
cd .worktree/backport-365214-to-release-24.05
git switch --create backport-365214-to-release-24.05
git cherry-pick -x 57c2e0af131c1dfda73d43101be61e98f239fa16 d539a4a7e4239f0da1fdd5e4fd9e74767c54c7fb c9d3bcdad35e4c2a7e2b2c4503acf8c1b9c42a2c
```
