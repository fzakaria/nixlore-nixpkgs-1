From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] homebox: init at 0.13.0; nixos/homebox: init
Date: Sat, 15 Jun 2024 13:50:57 +0000
Message-ID: <320060.rc1641177351@nixpkgs.nixlore.dev>
In-Reply-To: <320060.patch.4be8e799dba7@nixpkgs.nixlore.dev>
References: <320060@nixpkgs.nixlore.dev> <320060.patch.4be8e799dba7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320060#discussion_r1641177351
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ho/homebox/package.nix b/pkgs/by-name/ho/homebox/package.nix
> @@ -0,0 +1,138 @@
> [...]
> +      mkdir -p ./app/api/static/public
> +      cp -r ${frontend}/* ./app/api/static/public
> +    '';
> +
> +    meta = with lib; {
> +      mainProgram = "api";
> +      homepage = "https://hay-kot.github.io/homebox/";
> +      description = "Homebox is the inventory and organization system built for the Home User";

desc must not include the package name (per guidelines)

```suggestion
      description = "Inventory and organization system built for the home user";
```
