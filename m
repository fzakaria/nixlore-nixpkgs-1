From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] readexpro: init at 1.2
Date: Sat, 17 May 2025 14:44:08 +0000
Message-ID: <407653.rc2094140508@nixpkgs.nixlore.dev>
In-Reply-To: <407653.r2848301102@nixpkgs.nixlore.dev>
References: <407653@nixpkgs.nixlore.dev> <407653.r2848301102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407653#discussion_r2094140508
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/readexpro/default.nix b/pkgs/data/fonts/readexpro/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +    mkdir -p $out/share/fonts/
> +    cp -r $src/fonts/. $out/share/fonts/
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "The world-script expansion of Lexend";

Package descriptions shouldn't start with an article (see `pkgs/README.md` for the justification)
```suggestion
    description = "World-script expansion of Lexend";
```
