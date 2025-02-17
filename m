From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Linux kernels 2025-02-17
Date: Mon, 17 Feb 2025 12:52:59 +0000
Message-ID: <382806.c2663036404@nixpkgs.nixlore.dev>
In-Reply-To: <382806@nixpkgs.nixlore.dev>
References: <382806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382806#issuecomment-2663036404
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-382806-to-release-24.11 origin/release-24.11
cd .worktree/backport-382806-to-release-24.11
git switch --create backport-382806-to-release-24.11
git cherry-pick -x 4c5af6cdcdc6a371f811dbd6f5c91a0db5fafcb3 e6e7843606653fe4f0ba8b9118b31f3b26865da7 11fce8c32625ce70f3254e081797e5e1b4389304 d3a03c8ea9690da048a482ec2f3da9e546338591 7e8817eebdbcc3ab428159ae1962a93f29b6b74c eab7660870b755a087beb08c7e522bdbf9fa2286
```
