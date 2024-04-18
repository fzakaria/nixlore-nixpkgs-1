From: "0xB10C" <0xB10C@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitcoin: 26.1 -> 27.0
Date: Thu, 18 Apr 2024 08:40:02 +0000
Message-ID: <304767.rc1570274052@nixpkgs.nixlore.dev>
In-Reply-To: <304767.patch.1175703bd2f9@nixpkgs.nixlore.dev>
References: <304767@nixpkgs.nixlore.dev> <304767.patch.1175703bd2f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304767#discussion_r1570274052
X-GitHub-Login: 0xB10C
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/bitcoin/default.nix b/pkgs/applications/blockchains/bitcoin/default.nix
> @@ -33,14 +33,14 @@ let
> [...]
>  
>    src = fetchurl {
>      urls = [
>        "https://bitcoincore.org/bin/bitcoin-core-${version}/bitcoin-${version}.tar.gz"
>      ];
>      # hash retrieved from signed SHA256SUMS
> -    sha256 = "9164ee5d717b4a20cb09f0496544d9d32f365734814fe399f5cdb4552a9b35ee";
> +    sha256 = "9c1ee651d3b157baccc3388be28b8cf3bfcefcd2493b943725ad6040ca6b146b";

Post merge ACK. Matches what I expected. 

Thanks @fanquake!
