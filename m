From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fahclient: 8.1.18 -> 8.3.1
Date: Mon, 29 Jan 2024 08:02:55 +0000
Message-ID: <281830.rc1469201863@nixpkgs.nixlore.dev>
In-Reply-To: <281830.patch.c29cd49821ea@nixpkgs.nixlore.dev>
References: <281830@nixpkgs.nixlore.dev> <281830.patch.c29cd49821ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281830#discussion_r1469201863
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/foldingathome/client.nix b/pkgs/applications/science/misc/foldingathome/client.nix
> @@ -45,14 +45,16 @@ let
> [...]
>  
>        cp fah-client $out/bin/fah-client
>  
> -      cp install/lin/fah-client.desktop $out/share/applications/
> -      cp -r images $out/share/feh-client/
> -
> -      sed -e "s|Icon=.*|Icon=$out/share/feh-client/images/fahlogo.png|g" -i $out/share/applications/fah-client.desktop
> +      mkdir -p $out/share/applications

```suggestion
```
