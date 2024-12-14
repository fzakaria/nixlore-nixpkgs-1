From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] portmod: 2.6.2 -> 2.8.0
Date: Sat, 14 Dec 2024 08:52:14 +0000
Message-ID: <353324.rc1884984135@nixpkgs.nixlore.dev>
In-Reply-To: <353324.patch.1b84cdab493a@nixpkgs.nixlore.dev>
References: <353324@nixpkgs.nixlore.dev> <353324.patch.1b84cdab493a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353324#discussion_r1884984135
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/portmod/package.nix b/pkgs/by-name/po/portmod/package.nix
> @@ -113,13 +129,16 @@ python3Packages.buildPythonApplication rec {
> [...]
> +      "--prefix" "PATH" ":" "${lib.makeBinPath bin-programs}" \
> +      "--prefix" "LD_LIBRARY_PATH" ":" "${lib.makeLibraryPath extra-libs}" \
> +      "--set-default" "OPENMW_VERSION_FILE" "${openmw}/share/games/openmw/resources/version")
>    '';
>  
> -  meta = with lib; {
> +  meta = {
>      description = "mod manager for openMW based on portage";

```suggestion
    description = "Mod manager for OpenMW based on portage";
```
