From: "Gabriella439" <Gabriella439@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.mlx: upgrade and fix build
Date: Sun, 22 Dec 2024 04:09:28 +0000
Message-ID: <367011.rc1894764971@nixpkgs.nixlore.dev>
In-Reply-To: <367011.rc1894673101@nixpkgs.nixlore.dev>
References: <367011@nixpkgs.nixlore.dev> <367011.rc1894673101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367011#discussion_r1894764971
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openmpi/package.nix b/pkgs/by-name/op/openmpi/package.nix
> @@ -26,6 +26,7 @@
>    cudaPackages,
>    # Enable the Sun Grid Engine bindings
>    enableSGE ? false,
> +  enablePRRTE ? true,

I read it, but I don't believe what @markuskowa said is relevant.  You can try setting `enablePRRTE = False` and see for yourself that the OpenMPI support of `mlx` fails, so there is clearly a difference between enabling and disabling it.  If you think I misunderstood something then please elaborate or rephrase instead of restating what was already said (which is not helpful)
