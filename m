From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arma3-unix-launcher: init at 413
Date: Sun, 28 Jul 2024 22:00:00 +0000
Message-ID: <324452.rc1694344339@nixpkgs.nixlore.dev>
In-Reply-To: <324452.patch.37671895b59d@nixpkgs.nixlore.dev>
References: <324452@nixpkgs.nixlore.dev> <324452.patch.37671895b59d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324452#discussion_r1694344339
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/arma3-unix-launcher/package.nix b/pkgs/by-name/ar/arma3-unix-launcher/package.nix
> @@ -0,0 +1,85 @@
> [...]
> +    })
> +    # game won't launch with steam integration anyways, disable it
> +    ./disable_steam_integration.patch
> +  ];
> +
> +  meta = {
> +    homepage = "https://github.com/muttleyxd/arma3-unix-launcher/";
> +    description = "A clean, intuitive Arma 3 + DayZ SA Launcher for GNU/Linux and MacOS";

```suggestion
    description = "Clean & intuitive Arma 3 + DayZ SA Launcher";
```
