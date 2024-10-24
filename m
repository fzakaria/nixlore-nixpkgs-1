From: "gusgibbon" <gusgibbon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Package openfoam-org and add openfoam NixOS module
Date: Thu, 24 Oct 2024 17:23:52 +0000
Message-ID: <329527.rc1815451035@nixpkgs.nixlore.dev>
In-Reply-To: <329527.rc1815290487@nixpkgs.nixlore.dev>
References: <329527@nixpkgs.nixlore.dev> <329527.rc1815290487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329527#discussion_r1815451035
X-GitHub-Login: gusgibbon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openfoam-org/package.nix b/pkgs/by-name/op/openfoam-org/package.nix
> @@ -0,0 +1,122 @@
> [...]
> +    bash
> +    m4
> +    flex
> +    bison
> +  ];
> +  buildInputs = [
> +    fftw
> +    mpi

I believe you are correct, I probably just left that in there when packaging this.
