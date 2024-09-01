From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minecraft: use fhsenv to fix minecraft >1.19 and unmark as broken
Date: Sun, 01 Sep 2024 16:15:19 +0000
Message-ID: <326374.rc1740156104@nixpkgs.nixlore.dev>
In-Reply-To: <326374.patch.67d3481067ea@nixpkgs.nixlore.dev>
References: <326374@nixpkgs.nixlore.dev> <326374.patch.67d3481067ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326374#discussion_r1740156104
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/minecraft/default.nix b/pkgs/games/minecraft/default.nix
> @@ -41,16 +49,51 @@ let
> [...]
> +
> +    src = fetchzip {
> +      url = "https://web.archive.org/web/20240711212151/https://launcher.mojang.com/download/Minecraft.tar.gz";
> +      sha256 = "sha256-aCHY3yE/o8m7WbA+rY4mRd2FFJiqnBE5EtadwHLfbn0=";
> +    };
> +
> +    icon = fetchurl {
> +      url = "https://launcher.mojang.com/download/minecraft-launcher.svg";

```suggestion
      url = "https://web.archive.org/web/20240901161401/https://launcher.mojang.com/download/minecraft-launcher.svg";
```
