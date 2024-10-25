From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] starpls: 0.1.14 -> 0.1.15
Date: Fri, 25 Oct 2024 22:37:20 +0000
Message-ID: <349717.rc1817426692@nixpkgs.nixlore.dev>
In-Reply-To: <349717.patch.0b7768a68c75@nixpkgs.nixlore.dev>
References: <349717@nixpkgs.nixlore.dev> <349717.patch.0b7768a68c75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349717#discussion_r1817426692
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/starpls-bin/package.nix b/pkgs/by-name/st/starpls-bin/package.nix
> @@ -31,11 +36,20 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    description = "Language server for Starlark";
>      homepage = "https://github.com/withered-magic/starpls";
> -    description = "A language server for Starlark";
>      license = licenses.asl20;
> -    platforms = [ "aarch64-darwin" "x86_64-linux" ];
> +    platforms = attrNames manifest.assets;
>      maintainers = with maintainers; [ aaronjheng ];
>      mainProgram = "starpls";

sourceProvenance is missing
