From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] halide: 18.0.0 -> 19.0.0
Date: Wed, 22 Jan 2025 13:18:45 +0000
Message-ID: <375175.rc1925308673@nixpkgs.nixlore.dev>
In-Reply-To: <375175.patch.2fa5a892d927@nixpkgs.nixlore.dev>
References: <375175@nixpkgs.nixlore.dev> <375175.patch.2fa5a892d927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375175#discussion_r1925308673
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/halide/default.nix b/pkgs/development/compilers/halide/default.nix
> @@ -14,48 +15,78 @@
> [...]
> +      url = "https://github.com/halide/Halide/commit/ac2cd23951aff9ac3b765e51938f1e576f1f0ee9.diff";
> +      hash = "sha256-kHUecmmcz/4wLGAyo7NHHF3gMBDxPvhUH8vSC/n+Pd0=";
> +    })
> +    (fetchpatch {
> +      url = "https://github.com/halide/Halide/commit/59f4fff30f4ab628da9aa7e5f77a7f1bb218a779.diff";
> +      hash = "sha256-r+InpY1kDWeqWJUqbynFfwZZmnHG+fo3CVdAUlYCvcA=";
> +    })
> +  ];

Please leave comments on what these patches do.
