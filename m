From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] image/images: init
Date: Tue, 26 Nov 2024 17:45:08 +0000
Message-ID: <359328.rc1858989771@nixpkgs.nixlore.dev>
In-Reply-To: <359328.patch.148ba0671702@nixpkgs.nixlore.dev>
References: <359328@nixpkgs.nixlore.dev> <359328.patch.148ba0671702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359328#discussion_r1858989771
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/image/file-options.nix b/nixos/modules/image/file-options.nix
> @@ -0,0 +1,48 @@
> [...]
> +      '';
> +    };
> +
> +    filePath = lib.mkOption {
> +      type = lib.types.str;
> +      default = config.image.fileName;
> +      description = ''
> +          Path of the image, relative to `$out` in `system.build.image`.

```suggestion
        Path of the image, relative to `$out` in `system.build.image`.
```
