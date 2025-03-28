From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxKernel.kernels.linux_zen: 6.13.7-zen1 -> 6.14-zen1, linuxKernel.kernels.linux_lqx: 6.13.7-lqx1 -> 6.13.8-lqx1
Date: Fri, 28 Mar 2025 14:18:21 +0000
Message-ID: <392507.c2761501104@nixpkgs.nixlore.dev>
In-Reply-To: <392507@nixpkgs.nixlore.dev>
References: <392507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392507#issuecomment-2761501104
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-392507-to-release-24.11 origin/release-24.11
cd .worktree/backport-392507-to-release-24.11
git switch --create backport-392507-to-release-24.11
git cherry-pick -x 5c65c1bf3f13ae89ea7dc785114964944647f2ce 79c9a8953b6882733fac6355fe7776cf59b1826f
```
