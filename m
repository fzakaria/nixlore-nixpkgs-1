From: "CHN-beta" <CHN-beta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: cudaPackages.nvcpp and NVidia's HPC SDK
Date: Sat, 23 Nov 2024 03:58:05 +0000
Message-ID: <295654.c2495284630@nixpkgs.nixlore.dev>
In-Reply-To: <295654@nixpkgs.nixlore.dev>
References: <295654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295654#issuecomment-2495284630
X-GitHub-Login: CHN-beta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously, I packaged nvhpc using FHS env, and successfully used it to compile [VASP](https://www.vasp.at/). This makes every packaging using nvhpc needed to be compiled "manually" in fhsenv (write every configure, build, install steps by hand, could not use hooks from nixpkgs), but it does work. You could see the packages [here](https://github.com/CHN-beta/nixos/blob/c3ce8dbd23860bf2dd8cbc66a61801f9515603fd/packages/nvhpc.nix#L22).

Now I am trying to package it without FHS env. I am still working on it, currently not successful.
