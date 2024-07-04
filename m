From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] icestudio: init at 0.12
Date: Thu, 04 Jul 2024 04:22:17 +0000
Message-ID: <324068.rc1665094494@nixpkgs.nixlore.dev>
In-Reply-To: <324068.patch.20788f0673f8@nixpkgs.nixlore.dev>
References: <324068@nixpkgs.nixlore.dev> <324068.patch.20788f0673f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324068#discussion_r1665094494
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ic/icestudio/package.nix b/pkgs/by-name/ic/icestudio/package.nix
> @@ -0,0 +1,29 @@
> +{ lib, appimageTools, fetchurl }:
> +let
> +  pname = "icestudio";
> +  version = "0.12";
> +
> +  src = fetchurl {
> +    url = "https://github.com/FPGAwars/icestudio/releases/download/v${version}/${pname}-${version}-linux64.AppImage";

```suggestion
    url = "https://github.com/FPGAwars/icestudio/releases/download/v${version}/icestudio-${version}-linux64.AppImage";
```
