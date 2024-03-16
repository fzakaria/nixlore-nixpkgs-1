From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] biome: 1.5.3 -> 1.6.1
Date: Sat, 16 Mar 2024 16:36:38 +0000
Message-ID: <294400.rc1527198432@nixpkgs.nixlore.dev>
In-Reply-To: <294400.rc1518480480@nixpkgs.nixlore.dev>
References: <294400@nixpkgs.nixlore.dev> <294400.rc1518480480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294400#discussion_r1527198432
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/biome/default.nix b/pkgs/development/tools/biome/default.nix
> @@ -41,7 +41,7 @@ rustPlatform.buildRustPackage rec {
>  
>    cargoBuildFlags = [ "-p=biome_cli" ];
>    cargoTestFlags = cargoBuildFlags ++
> -    # skip a broken test from v1.5.3 release
> +    # skip a broken test from v1.6.0 release
>      # this will be removed on the next version
>      [ "-- --skip=diagnostics::test::termination_diagnostic_size" ];

Actually biome fails to build without this
