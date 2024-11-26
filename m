From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] image/images: init
Date: Tue, 26 Nov 2024 17:44:58 +0000
Message-ID: <359328.rc1858989557@nixpkgs.nixlore.dev>
In-Reply-To: <359328.patch.148ba0671702@nixpkgs.nixlore.dev>
References: <359328@nixpkgs.nixlore.dev> <359328.patch.148ba0671702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359328#discussion_r1858989557
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/image/file-options.nix b/nixos/modules/image/file-options.nix
> @@ -0,0 +1,48 @@
> [...]
> +    # as a target left anymore (i.e. 24.11). We can't do it
> +    # before, as some source options where writable before.
> +    # Those should use image.baseName and image.extension instead.
> +    fileName = lib.mkOption {
> +      type = lib.types.str;
> +      default = "${config.image.baseName}.${config.image.extension}";
> +      description = ''
> +          Filename of the image including all extensions (e.g `image_1.raw` or

```suggestion
        Filename of the image including all extensions (e.g `image_1.raw` or
```
