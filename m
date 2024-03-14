From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rambox: 2.3.0 -> 2.3.1
Date: Thu, 14 Mar 2024 01:35:26 +0000
Message-ID: <295750.rc1524097786@nixpkgs.nixlore.dev>
In-Reply-To: <295750.patch.246afceb5554@nixpkgs.nixlore.dev>
References: <295750@nixpkgs.nixlore.dev> <295750.patch.246afceb5554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295750#discussion_r1524097786
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/rambox/default.nix b/pkgs/applications/networking/instant-messengers/rambox/default.nix
> @@ -2,11 +2,11 @@
> [...]
>    pname = "rambox";
> -  version = "2.3.0";
> +  version = "2.3.1";
>  
>    src = fetchurl {
>      url = "https://github.com/ramboxapp/download/releases/download/v${version}/Rambox-${version}-linux-x64.AppImage";
> -    sha256 = "sha256-PmTiXQp+AkTwCKisH1tR6B1+cHPx25P8FAAlLvKEb3w=";
> +    sha256 = "sha256-fSj/AX1uCUAC3Vg5+rtGF3IDPFTHRAgJ8CPVL8BYc+E=";

```suggestion
    hash = "sha256-fSj/AX1uCUAC3Vg5+rtGF3IDPFTHRAgJ8CPVL8BYc+E=";
```
