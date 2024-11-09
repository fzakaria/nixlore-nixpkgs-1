From: "Kek5chen" <Kek5chen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wings: format via nixfmt; bump to 2.3
Date: Sat, 09 Nov 2024 13:32:13 +0000
Message-ID: <354534.rc1835364202@nixpkgs.nixlore.dev>
In-Reply-To: <354534.r2425320352@nixpkgs.nixlore.dev>
References: <354534@nixpkgs.nixlore.dev> <354534.r2425320352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354534#discussion_r1835364202
X-GitHub-Login: Kek5chen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/wings/default.nix b/pkgs/applications/graphics/wings/default.nix
> @@ -41,15 +65,17 @@ stdenv.mkDerivation rec {
> [...]
>      chmod +x $out/bin/wings
> +    runHook postInstall
>    '';
>  
>    meta = {
>      homepage = "http://www.wings3d.com/";
>      description = "Subdivision modeler inspired by Nendo and Mirai from Izware";
>      license = lib.licenses.tcltk;

```suggestion
    license = licenses.tcltk;
```
