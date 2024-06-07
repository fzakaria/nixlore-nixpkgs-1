From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Treewide cleanup meta description
Date: Fri, 07 Jun 2024 16:59:41 +0000
Message-ID: <317959.rc1631477553@nixpkgs.nixlore.dev>
In-Reply-To: <317959.rc1631446985@nixpkgs.nixlore.dev>
References: <317959@nixpkgs.nixlore.dev> <317959.rc1631446985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317959#discussion_r1631477553
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/freac/default.nix b/pkgs/applications/audio/freac/default.nix
> @@ -29,7 +29,7 @@ stdenv.mkDerivation rec {
>    ];
>  
>    meta = with lib; {
> -    description = "The fre:ac audio converter project";
> +    description = "Fre:ac audio converter project";

How about the following extracted from https://www.freac.org?
```suggestion
    description = "Audio converter and CD ripper with support for various popular formats and encoders";
```
