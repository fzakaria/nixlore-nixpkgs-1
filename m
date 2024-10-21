From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edopro: init
Date: Mon, 21 Oct 2024 23:22:22 +0000
Message-ID: <342365.rc1809651920@nixpkgs.nixlore.dev>
In-Reply-To: <342365.patch.4c518a525d4d@nixpkgs.nixlore.dev>
References: <342365@nixpkgs.nixlore.dev> <342365.patch.4c518a525d4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342365#discussion_r1809651920
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ed/edopro/package.nix b/pkgs/by-name/ed/edopro/package.nix
> @@ -0,0 +1,320 @@
> [...]
> +        ]
> +      }';
> +
> +      exec ${edopro}/bin/ygopro -C $EDOPRO_DIR $@
> +    '';
> +
> +  edopro-desktop = runCommandLocal "io.github.edo9300.EDOPro.desktop" { } ''
> +    cp ${assets.src}/config/io.github.edo9300.EDOPro.desktop.in desktop-template

(cont.)

```suggestion
    cp ${assets}/config/io.github.edo9300.EDOPro.desktop.in desktop-template
```
