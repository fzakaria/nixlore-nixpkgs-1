From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teleport_17: 17.4.8 -> 17.5.0
Date: Thu, 05 Jun 2025 19:25:23 +0000
Message-ID: <414047.c2945830361@nixpkgs.nixlore.dev>
In-Reply-To: <414047@nixpkgs.nixlore.dev>
References: <414047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414047#issuecomment-2945830361
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-414047-to-release-24.11 origin/release-24.11
cd .worktree/backport-414047-to-release-24.11
git switch --create backport-414047-to-release-24.11
git cherry-pick -x b5fa3b319dd9bcb17ff1d279863e571189b443df
```
