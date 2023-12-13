From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: jupyter doc & API discussion
Date: Wed, 13 Dec 2023 22:04:14 +0000
Message-ID: <269331.c1854770813@nixpkgs.nixlore.dev>
In-Reply-To: <269331@nixpkgs.nixlore.dev>
References: <269331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269331#issuecomment-1854770813
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@natsukium do you agree with the plan ? 

At least with the easy part:
> Create pkgs/applications/editors/jupyter-kernels/default.nix, containing a map of all kernel names => kernel definitions.
> Expose this in all-packages.nix as jupyter-kernels.

I have some cycles to allocate to that. I am interested in adding `mKernelForIhaskell` functions for instances in jupyter/lib.nix. 

It might be interesting to create a #jupyter room in the nixpkgs matrix space, no ?
