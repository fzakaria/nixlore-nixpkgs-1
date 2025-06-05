From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] tests.cuda.db: init
Date: Thu, 05 Jun 2025 17:04:15 +0000
Message-ID: <406740.rc2129365940@nixpkgs.nixlore.dev>
In-Reply-To: <406740.rc2124064565@nixpkgs.nixlore.dev>
References: <406740@nixpkgs.nixlore.dev> <406740.rc2124064565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406740#discussion_r2129365940
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/_cuda/db/bootstrap/static.nix b/pkgs/development/cuda-modules/_cuda/db/bootstrap/static.nix
> @@ -0,0 +1,91 @@
> [...]
> +      {
> +        compiled = lib.licenses.unfree;
> +        distribution_path = lib.mkDefault null;
> +        license_path = lib.mkDefault null;
> +      }
> +      {
> +        shortName = {
> +          "CUDA Toolkit" = 1;

I am, yes.

If at all possible, I'd also like to see all the files imported as part of the `_cuda` fixed-point rather than their doing imports for each other and lib at the top in `let...in` blocks.
