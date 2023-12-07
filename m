From: "ajaxbits" <ajaxbits@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] paperless-ngx: 2.0.1 -> 2.1.1
Date: Thu, 07 Dec 2023 15:19:19 +0000
Message-ID: <272563.rc1419130810@nixpkgs.nixlore.dev>
In-Reply-To: <272563.rc1418932299@nixpkgs.nixlore.dev>
References: <272563@nixpkgs.nixlore.dev> <272563.rc1418932299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272563#discussion_r1419130810
X-GitHub-Login: ajaxbits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/paperless-ngx/default.nix b/pkgs/applications/office/paperless-ngx/default.nix
> @@ -46,14 +54,26 @@ let
> [...]
> +      giflib
> +      libjpeg
> +      libpng
> +      librsvg
> +      pango
> +      pkg-config
> +    ] ++ lib.optionals stdenv.isDarwin [
> +      mupdf

Had some errors around `mutool` on aarch64-Darwin. But I'll reevaluate to see if I need this after putting pkg-config in the right place.
