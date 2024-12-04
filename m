From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313: 3.13.0 -> 3.13.1
Date: Wed, 04 Dec 2024 14:58:05 +0000
Message-ID: <361632.c2517676034@nixpkgs.nixlore.dev>
In-Reply-To: <361632@nixpkgs.nixlore.dev>
References: <361632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361632#issuecomment-2517676034
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-361632-to-release-24.05 origin/release-24.05
cd .worktree/backport-361632-to-release-24.05
git switch --create backport-361632-to-release-24.05
git cherry-pick -x 1ec7e4eb52f097eaf65e4c6c94bd7fdced865944
```
