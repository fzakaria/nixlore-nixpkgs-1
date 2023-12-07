From: "ajaxbits" <ajaxbits@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] paperless-ngx: 2.0.1 -> 2.1.1
Date: Thu, 07 Dec 2023 15:18:09 +0000
Message-ID: <272563.rc1419129020@nixpkgs.nixlore.dev>
In-Reply-To: <272563.rc1418932427@nixpkgs.nixlore.dev>
References: <272563@nixpkgs.nixlore.dev> <272563.rc1418932427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272563#discussion_r1419129020
X-GitHub-Login: ajaxbits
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

Thanks for linking those docs! I'll try to see if i can get rid of them.
