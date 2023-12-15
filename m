From: "kashw2" <kashw2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trunk: 0.17.2 -> 0.18.0
Date: Fri, 15 Dec 2023 21:25:17 +0000
Message-ID: <274304.rc1428501767@nixpkgs.nixlore.dev>
In-Reply-To: <274304.rc1427453023@nixpkgs.nixlore.dev>
References: <274304@nixpkgs.nixlore.dev> <274304.rc1427453023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274304#discussion_r1428501767
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/trunk/default.nix b/pkgs/development/tools/trunk/default.nix
> @@ -20,7 +20,7 @@ rustPlatform.buildRustPackage rec {
>    # requires network
>    checkFlags = [ "--skip=tools::tests::download_and_install_binaries" ];
>  
> -  cargoHash = "sha256-+jz0J1qFK2fZ4OX089pgNtT2vfiOTf39qQjeXmLoFNs=";
> +  cargoHash = "sha256-RMB06jiuD+3uKkNPo5Mfyjl574f5IszTLgQcow0d5uI=";

Have fixed this in https://github.com/NixOS/nixpkgs/pull/274304/commits/0767cfe9d29fb60ee521efae9fe2bf77f0ef1043 using a conditional to give a different `cargoHash` dependent on the users architecture
