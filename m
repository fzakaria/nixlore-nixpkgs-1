From: "mrnossiom" <mrnossiom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] figma-linux: add NIXOS_OZONE_WL workaround
Date: Sun, 12 May 2024 11:26:07 +0000
Message-ID: <309406.rc1597617041@nixpkgs.nixlore.dev>
In-Reply-To: <309406.rc1597616860@nixpkgs.nixlore.dev>
References: <309406@nixpkgs.nixlore.dev> <309406.rc1597616860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309406#discussion_r1597617041
X-GitHub-Login: mrnossiom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/figma-linux/default.nix b/pkgs/applications/graphics/figma-linux/default.nix
> @@ -17,7 +17,12 @@ stdenv.mkDerivation (finalAttrs: {
>      hash = "sha256-9UfyCqgsg9XAFyZ7V7TogkQou4x+ixFUfjXZ1/qlDmA=";
>    };
>  
> -  nativeBuildInputs = [ autoPatchelfHook dpkg wrapGAppsHook3 ];
> +  nativeBuildInputs = [
> +    autoPatchelfHook
> +    dpkg
> +    makeWrapper

You mean above the others ? I sorted alphabetically
