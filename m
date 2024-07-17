From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] friction-graphics: init at 1.0.0-rc.3
Date: Wed, 17 Jul 2024 21:14:28 +0000
Message-ID: <322957.rc1681761527@nixpkgs.nixlore.dev>
In-Reply-To: <322957.patch.786876dc1e45@nixpkgs.nixlore.dev>
References: <322957@nixpkgs.nixlore.dev> <322957.patch.786876dc1e45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322957#discussion_r1681761527
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/friction-graphics/package.nix b/pkgs/by-name/fr/friction-graphics/package.nix
> @@ -0,0 +1,92 @@
> [...]
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp src/app/friction $out/friction
> +  '';
> +  meta = with lib; {
> +    description = "Vector motion graphics program";
> +    longDescription =
> +      "Friction is a powerful and versatile motion graphics application that allows you to create stunning vector and raster animations for web and video platforms with ease.";

```suggestion
    longDescription = ''
      Friction is a powerful and versatile motion graphics application that allows you
      to create stunning vector and raster animations for web and video platforms with ease.
    '';
```
