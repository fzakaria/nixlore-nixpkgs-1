From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages.{clang,mlir}: Mark big-parallel
Date: Mon, 28 Apr 2025 20:21:25 +0000
Message-ID: <401669.c2836441365@nixpkgs.nixlore.dev>
In-Reply-To: <401669@nixpkgs.nixlore.dev>
References: <401669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401669#issuecomment-2836441365
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably not `bolt` and `tblgen`, as I see they're only around 5 minutes with -j2 which seems fast enough for normal scheduling:
https://hydra.nixos.org/build/295630939#tabs-buildsteps
https://hydra.nixos.org/build/288268327#tabs-buildsteps

The other two (`clang`, `mlir`)  do seem suitable, at a glance.
