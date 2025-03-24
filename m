From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Linux kernel updates 2025-03-23
Date: Mon, 24 Mar 2025 15:58:13 +0000
Message-ID: <392238.c2748626822@nixpkgs.nixlore.dev>
In-Reply-To: <392238@nixpkgs.nixlore.dev>
References: <392238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392238#issuecomment-2748626822
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-392238-to-release-24.11 origin/release-24.11
cd .worktree/backport-392238-to-release-24.11
git switch --create backport-392238-to-release-24.11
git cherry-pick -x a4b8638971a85816eab926ccd939d1c36cac3b37 2352fae8f2d2fd9946cb5e3a4b8c7b8cae164776 a561f863719ed8366290f300ce7890ed66e82d97 070d596bd36dfc7af2ec9b8028f212d85fdde46e 805a5ad7f14d13fc50a13896eeffbb7ac6a3ffa5 7f74ec1dbba9e841d7d099d39129d20fd21feeff 6976734598bda1e72787aca1d8e3b6a99170c576 a187f23b4fd57f49b97827b2a3ed7eb751c2c960
```
