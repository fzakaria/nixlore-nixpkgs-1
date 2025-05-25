From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uutils-coreutils: 0.0.30 -> 0.1.0
Date: Sun, 25 May 2025 22:52:44 +0000
Message-ID: <410674.rc2106328114@nixpkgs.nixlore.dev>
In-Reply-To: <410674.patch.c3e984041f4a@nixpkgs.nixlore.dev>
References: <410674@nixpkgs.nixlore.dev> <410674.patch.c3e984041f4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410674#discussion_r2106328114
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/uu/uutils-coreutils/package.nix b/pkgs/by-name/uu/uutils-coreutils/package.nix
> @@ -10,26 +10,34 @@
> [...]
> -    hash = "sha256-DsVLp2Y15k+KQI7S6A4hylOhJN016MEdEWx9VQIQEgQ=";
> +    hash = "sha256-PTIypl9uqFkp6GrF7Pp40AItbWFlXT2V2x/C8L2J8S0=";
>    };
>  
> +  buildInputs = [
> +    libselinux
> +  ];
> +

This one too?
