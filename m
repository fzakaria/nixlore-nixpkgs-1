From: "motiejus" <motiejus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] init compressDrv and compressDrvWeb
Date: Mon, 29 Jul 2024 12:23:01 +0000
Message-ID: <292324.rc1695119476@nixpkgs.nixlore.dev>
In-Reply-To: <292324.rc1685503309@nixpkgs.nixlore.dev>
References: <292324@nixpkgs.nixlore.dev> <292324.rc1685503309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292324#discussion_r1695119476
X-GitHub-Login: motiejus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/compress-drv/web.nix b/pkgs/build-support/compress-drv/web.nix
> @@ -0,0 +1,111 @@
> [...]
> +    The compressor program that will be executed to get the `COMPRESSOR`
> +    extension. Must have {}, which will be substituted with the file name.
> +
> +    Examples (defaults as of writing):
> +
> +      compressor-gz = "${zopfli}/bin/zopfli --keep {}";
> +      compressor-br = "${brotli}/bin/brotli --keep --no-copy-stat {}";
> +*/

I am not sure how to check; I mostly cargo-culted the comment format from the functions I like in `lib/`.
