From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add osv and parquet derivations
Date: Mon, 10 Mar 2025 22:01:06 +0000
Message-ID: <374073.rc1988085288@nixpkgs.nixlore.dev>
In-Reply-To: <374073.patch.0c1dc9d21adb@nixpkgs.nixlore.dev>
References: <374073@nixpkgs.nixlore.dev> <374073.patch.0c1dc9d21adb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374073#discussion_r1988085288
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ruby-modules/gem-config/default.nix b/pkgs/development/ruby-modules/gem-config/default.nix
> @@ -648,6 +699,57 @@ in
> [...]
> +      cargo
> +      rustc
> +      rustPlatform.cargoSetupHook
> +      rustPlatform.bindgenHook
> +    ];
> +
> +    # Cargo dependencies
> +    cargoDeps = rustPlatform.fetchCargoTarball {

should use `fetchCargoVendor` #378288
