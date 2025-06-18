From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [WIP] prrte/pmix: major updates
Date: Wed, 18 Jun 2025 09:58:02 +0000
Message-ID: <411370.c2983541344@nixpkgs.nixlore.dev>
In-Reply-To: <411370@nixpkgs.nixlore.dev>
References: <411370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411370#issuecomment-2983541344
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased, fixed merge conflict and added the openmpi 5.0.{6 -> 7} update from https://github.com/NixOS/nixpkgs/pull/402993 . Maybe now, with [slurm-25-05-0-1](https://github.com/SchedMD/slurm/releases/tag/slurm-25-05-0-1) from 3 weeks ago slurm won't fail:

@ofborg test slurm
