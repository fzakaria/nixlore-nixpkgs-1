From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-23.05] slurm: 23.02.6.1 -> 23.02.7.1
Date: Fri, 15 Dec 2023 10:17:06 +0000
Message-ID: <274341.r1783526209@nixpkgs.nixlore.dev>
In-Reply-To: <274341@nixpkgs.nixlore.dev>
References: <274341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274341#pullrequestreview-1783526209
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

No new failures, looks fine.

Result of `nixpkgs-review pr 274341` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- python310Packages.pyslurm
- python310Packages.pyslurm.dist
- python311Packages.pyslurm
- python311Packages.pyslurm.dist

  4 packages built:

- slurm
- slurm-spank-stunnel
- slurm-spank-x11
- slurm.dev

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
