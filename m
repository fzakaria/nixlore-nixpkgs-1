From: "PhoqueEberlue" <PhoqueEberlue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] starpu: init at 1.4.7
Date: Wed, 23 Apr 2025 13:08:09 +0000
Message-ID: <384975.rc2056017394@nixpkgs.nixlore.dev>
In-Reply-To: <384975.rc2055433603@nixpkgs.nixlore.dev>
References: <384975@nixpkgs.nixlore.dev> <384975.rc2055433603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384975#discussion_r2056017394
X-GitHub-Login: PhoqueEberlue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/starpu/package.nix b/pkgs/by-name/st/starpu/package.nix
> @@ -0,0 +1,114 @@
> [...]
> +
> +  inherit enableSimgrid;
> +  inherit enableMPI;
> +  inherit enableCUDA;
> +
> +  src = fetchzip {
> +    url = "https://files.inria.fr/starpu/starpu-${finalAttrs.version}/starpu-${finalAttrs.version}.tar.gz";
> +    hash = "sha256-6AjQr+2nSJ/uYjJ6II4vJgxj5nHuvlsLvPGZZv/cU8M=";

Hmm, very strange on my side the hash seems correct. I don't see any new patch upstream as 1.4.7 is a stable release.
But it seems to only happen on x86_64-darwin?
