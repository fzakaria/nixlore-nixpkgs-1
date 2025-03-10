From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/services.mysql: fix wait for galera cluster sync to be done
Date: Mon, 10 Mar 2025 21:44:29 +0000
Message-ID: <381333.c2711917338@nixpkgs.nixlore.dev>
In-Reply-To: <381333@nixpkgs.nixlore.dev>
References: <381333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381333#issuecomment-2711917338
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-381333-to-release-24.11 origin/release-24.11
cd .worktree/backport-381333-to-release-24.11
git switch --create backport-381333-to-release-24.11
git cherry-pick -x 41ec4243d12522fa20d009acf65f3c5da863c81f 534f90a2622be2f72a223d89f906a75e5ce98675 e00090dddf76e21568b5c316f35713625c1d0b65
```
