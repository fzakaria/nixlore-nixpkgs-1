From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [25.05] headscale: patch /machine/map endpoint vulnerability
Date: Sat, 07 Jun 2025 09:28:12 +0000
Message-ID: <414589.c2952238268@nixpkgs.nixlore.dev>
In-Reply-To: <414589@nixpkgs.nixlore.dev>
References: <414589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414589#issuecomment-2952238268
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-414589-to-release-24.11 origin/release-24.11
cd .worktree/backport-414589-to-release-24.11
git switch --create backport-414589-to-release-24.11
git cherry-pick -x 6879530a886ae6d0a85e310f9520dd2a3bc1c784
```
