From: "motiejus" <motiejus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] init compressDrv and compressDrvWeb
Date: Mon, 29 Jul 2024 12:21:34 +0000
Message-ID: <292324.rc1695117652@nixpkgs.nixlore.dev>
In-Reply-To: <292324.rc1685500014@nixpkgs.nixlore.dev>
References: <292324@nixpkgs.nixlore.dev> <292324.rc1685500014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292324#discussion_r1695117652
X-GitHub-Login: motiejus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/compress-drv/web.nix b/pkgs/build-support/compress-drv/web.nix
> @@ -0,0 +1,111 @@
> [...]
> +  compressDrv,
> +}: drv: {
> +  formats ? ["css" "js" "svg" "ttf" "eot" "txt" "xml" "map" "html" "json" "webmanifest"],
> +  extraFormats ? [],
> +  compressors ? ["gz" "br"],
> +  extraCompressors ? [],
> +  ...
> +} @ args:

Excellent idea, `compressors` is now an attrset.
