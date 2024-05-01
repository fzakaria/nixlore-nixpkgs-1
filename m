From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slurm: 23.11.5.1 -> 23.11.6.1
Date: Wed, 01 May 2024 08:04:41 +0000
Message-ID: <307973.r2033198126@nixpkgs.nixlore.dev>
In-Reply-To: <307973@nixpkgs.nixlore.dev>
References: <307973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307973#pullrequestreview-2033198126
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nixpkgs-review pr 307973` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- python311Packages.pyslurm
- python311Packages.pyslurm.dist
- python312Packages.pyslurm
- python312Packages.pyslurm.dist

  4 packages built:

- slurm
- slurm-spank-stunnel
- slurm-spank-x11
- slurm.dev

Builds for `pyslurm` were already failing as of e664e09707577c9a19c2220c33db55a45cc7c895, so this is not the cause

Reviewed-by: getchoo <getchoo@users.noreply.github.com>
