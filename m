From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lightworks: 2023.2 -> 2025.1
Date: Wed, 13 Nov 2024 03:40:48 +0000
Message-ID: <355576.rc1839344856@nixpkgs.nixlore.dev>
In-Reply-To: <355576.patch.bd0c863eb4c2@nixpkgs.nixlore.dev>
References: <355576@nixpkgs.nixlore.dev> <355576.patch.bd0c863eb4c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355576#discussion_r1839344856
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/lightworks/package.nix b/pkgs/by-name/li/lightworks/package.nix
> @@ -49,18 +51,20 @@ let
> [...]
>      pname = "lightworks";
>  
>      src =
>        if stdenv.hostPlatform.system == "x86_64-linux" then
>          fetchurl {
>            url = "https://cdn.lwks.com/releases/${version}/lightworks_${version}_r${rev}.deb";
> -          sha256 = "sha256-Xjcqdhe85YdPX8AHpKmo/K77AURg0JvtqIvilQOV2ek=";
> +          sha256 = "sha256-opYbWzZYim5wqSaxDeGmc10XxFkkE521PDB8OULh7Jc=";

```suggestion
          hash = "sha256-opYbWzZYim5wqSaxDeGmc10XxFkkE521PDB8OULh7Jc=";
```
