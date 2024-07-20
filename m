From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] init compressDrv and compressDrvWeb
Date: Sat, 20 Jul 2024 17:00:39 +0000
Message-ID: <292324.rc1685503309@nixpkgs.nixlore.dev>
In-Reply-To: <292324.patch.bbd0655ae828@nixpkgs.nixlore.dev>
References: <292324@nixpkgs.nixlore.dev> <292324.patch.bbd0655ae828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292324#discussion_r1685503309
X-GitHub-Login: Ma27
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

My knowledge on the documentation infrastructure is a little outdated, so excuse my ignorance, but does this doc-comment appear in one of the manuals?
