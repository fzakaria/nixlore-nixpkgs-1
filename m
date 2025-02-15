From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flex-ndax: clean up and provide update script
Date: Sat, 15 Feb 2025 21:29:44 +0000
Message-ID: <382025.rc1957194542@nixpkgs.nixlore.dev>
In-Reply-To: <382025.patch.ebc5f97fc87f@nixpkgs.nixlore.dev>
References: <382025@nixpkgs.nixlore.dev> <382025.patch.ebc5f97fc87f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382025#discussion_r1957194542
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flex-ndax/package.nix b/pkgs/by-name/fl/flex-ndax/package.nix
> @@ -21,12 +22,14 @@ buildGoModule rec {
>  
>    vendorHash = "sha256-05LWJm4MoJqjJaFrBZvutKlqSTGl4dSp433AfHHO6LU=";
>  
> -  meta = with lib; {
> +  passthru.updateScript = nix-update-script { };

Same here as in https://github.com/NixOS/nixpkgs/pull/382026/files#r1957194409:

https://github.com/NixOS/nixpkgs/pulls?q=is%3Apr+flex-ndax+is%3Aclosed+author%3Ar-ryantm+
