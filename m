From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2024-04-12
Date: Thu, 18 Apr 2024 07:43:51 +0000
Message-ID: <303527.c2063232943@nixpkgs.nixlore.dev>
In-Reply-To: <303527@nixpkgs.nixlore.dev>
References: <303527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303527#issuecomment-2063232943
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [x] `python3Packages.dask` (both pythons, probably all platforms, blocking a few hundred jobs)
  https://hydra.nixos.org/build/256435947/nixlog/2/tail
  I tried updating but that runs into a different error which I couldn't immediately resolve.
  @fridh or @mweinelt might be interested in dask
  Patched in e2c4ab09c735
