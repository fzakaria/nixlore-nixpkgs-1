From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] paperless-ngx: 2.0.1 -> 2.1.1
Date: Thu, 07 Dec 2023 13:01:58 +0000
Message-ID: <272563.rc1418932427@nixpkgs.nixlore.dev>
In-Reply-To: <272563.patch.435b0778e223@nixpkgs.nixlore.dev>
References: <272563@nixpkgs.nixlore.dev> <272563.patch.435b0778e223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272563#discussion_r1418932427
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/paperless-ngx/default.nix b/pkgs/applications/office/paperless-ngx/default.nix
> @@ -46,14 +54,26 @@ let
> [...]
>        xcbuild
>      ];
>  
> +    buildInputs = [
> +      cairo
> +      giflib
> +      libjpeg
> +      libpng

According to https://github.com/Automattic/node-canvas#compiling we only need this on darwin/bsd.
