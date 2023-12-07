From: "ajaxbits" <ajaxbits@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] paperless-ngx: 2.0.1 -> 2.1.1
Date: Thu, 07 Dec 2023 22:37:23 +0000
Message-ID: <272563.rc1419733011@nixpkgs.nixlore.dev>
In-Reply-To: <272563.rc1418920382@nixpkgs.nixlore.dev>
References: <272563@nixpkgs.nixlore.dev> <272563.rc1418920382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272563#discussion_r1419733011
X-GitHub-Login: ajaxbits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/paperless-ngx/default.nix b/pkgs/applications/office/paperless-ngx/default.nix
> @@ -46,14 +54,26 @@ let
> [...]
> +      libjpeg
> +      libpng
> +      librsvg
> +      pango
> +      pkg-config
> +    ] ++ lib.optionals stdenv.isDarwin [
> +      mupdf
> +    ];

Confirmed!
