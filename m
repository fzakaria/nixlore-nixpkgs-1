From: "tu-maurice" <tu-maurice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fishnet: 2.5.1 -> 2.7.1
Date: Sat, 28 Oct 2023 05:25:41 +0000
Message-ID: <263247.rc1375170983@nixpkgs.nixlore.dev>
In-Reply-To: <263247.patch.30a04f134941@nixpkgs.nixlore.dev>
References: <263247@nixpkgs.nixlore.dev> <263247.patch.30a04f134941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263247#discussion_r1375170983
X-GitHub-Login: tu-maurice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/fishnet/default.nix b/pkgs/servers/fishnet/default.nix
> @@ -29,19 +29,18 @@ rustPlatform.buildRustPackage rec {
> [...]
>    meta = with lib; {
>      description = "Distributed Stockfish analysis for lichess.org";
> -    homepage = "https://github.com/niklasf/fishnet";
> +    homepage = "https://github.com/lichess-org/fishnet";
>      license = licenses.gpl3Plus;
>      maintainers = with maintainers; [ tu-maurice ];
> -    platforms = [ "x86_64-linux" ];
> +    platforms = [ "aarch64-linux" "x6_64-linux" ];

Typo! Should be `x86_64-linux`
