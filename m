From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] astromenace: 1.4.1 -> 1.4.2, adopt
Date: Thu, 04 Jul 2024 09:57:20 +0000
Message-ID: <316218.rc1665465296@nixpkgs.nixlore.dev>
In-Reply-To: <316218.patch.9e5283f3604e@nixpkgs.nixlore.dev>
References: <316218@nixpkgs.nixlore.dev> <316218.patch.9e5283f3604e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316218#discussion_r1665465296
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/astromenace/default.nix b/pkgs/games/astromenace/default.nix
> @@ -1,40 +1,77 @@
> [...]
> -    #!${runtimeShell}
> -    $out/AstroMenace --dir=$out
> -    EOF
> -
> -    chmod 755 $out/bin/AstroMenace
> +  installPhase = ''
> +    mkdir -p $out/share/astromenace
> +    #cp -r ../gamedata $out/share/astromenace/

```suggestion
```
