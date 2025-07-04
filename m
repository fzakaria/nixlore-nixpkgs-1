From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxKernel.kernels.linux_lqx: 6.15.3 -> 6.15.4
Date: Fri, 04 Jul 2025 08:29:57 +0000
Message-ID: <422281.c3034970133@nixpkgs.nixlore.dev>
In-Reply-To: <422281@nixpkgs.nixlore.dev>
References: <422281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422281#issuecomment-3034970133
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-422281-to-release-25.05 origin/release-25.05
cd .worktree/backport-422281-to-release-25.05
git switch --create backport-422281-to-release-25.05
git cherry-pick -x 4ade3719f09d94629f10e047c9caad9b93ca8038
```
