From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swagger-typescript-api: 13.2.2 -> 13.2.3; add `meta.changelog`
Date: Wed, 18 Jun 2025 08:27:55 +0000
Message-ID: <417667.rc2153985911@nixpkgs.nixlore.dev>
In-Reply-To: <417667.patch.0711c5e181d1@nixpkgs.nixlore.dev>
References: <417667@nixpkgs.nixlore.dev> <417667.patch.0711c5e181d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417667#discussion_r2153985911
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/swagger-typescript-api/package.nix b/pkgs/by-name/sw/swagger-typescript-api/package.nix
> @@ -57,9 +57,10 @@ stdenv.mkDerivation (finalAttrs: {
>    '';
>  
>    meta = {
> -    mainProgram = "swagger-typescript-api";
> +    mainProgram = pname;

Please revert this part, #277994
