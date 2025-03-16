From: "haylinmoore" <haylinmoore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cook-cli: 0.7.1 -> 0.10.0
Date: Sun, 16 Mar 2025 22:06:20 +0000
Message-ID: <389900.rc1997745485@nixpkgs.nixlore.dev>
In-Reply-To: <389900.patch.3cd192996a0b@nixpkgs.nixlore.dev>
References: <389900@nixpkgs.nixlore.dev> <389900.patch.3cd192996a0b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389900#discussion_r1997745485
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cook-cli/package.nix b/pkgs/by-name/co/cook-cli/package.nix
> @@ -10,17 +10,17 @@
> [...]
>      rev = "v${version}";
> -    hash = "sha256-3gLVsk6GCxOG24Md7E9fk28Vnc4kVDdwyZUD/GtSwFE=";
> +    hash = "sha256-1m2+etJG+33fPTxBF8qT/U9WiZGcSn9r0WlK5PDL6/Q=";
>    };
>  
>    useFetchCargoVendor = true;
> -  cargoHash = "sha256-EoTCKpH8G3SsXkhQVsr9aX4Cupm+fzPtXHpoM1knqss=";
> +  cargoHash = "sha256-yEYNLdWgqSH/SpLYolDihIn2gdcMU0O73k/EBO54kHc=";

error: hash mismatch in fixed-output derivation '/nix/store/165g2da8wq398n2pqv82pa8asnhhl8zv-cook-cli-0.10.0-vendor-staging.drv':
         specified: sha256-yEYNLdWgqSH/SpLYolDihIn2gdcMU0O73k/EBO54kHc=
            got:    sha256-3tWVCP80a6odmi9C0klLbfO5UmdFczyUY8KQSaMIyw4=
