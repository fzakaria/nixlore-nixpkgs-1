From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/iso-image: improved grub and media config
Date: Wed, 10 Jan 2024 09:49:53 +0000
Message-ID: <279994.rc1447132256@nixpkgs.nixlore.dev>
In-Reply-To: <279994.patch.4dd3bc0003e8@nixpkgs.nixlore.dev>
References: <279994@nixpkgs.nixlore.dev> <279994.patch.4dd3bc0003e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279994#discussion_r1447132256
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/cd-dvd/iso-image.nix b/nixos/modules/installer/cd-dvd/iso-image.nix
> @@ -548,7 +574,20 @@ in
> [...]
> +      '';
> +    };
> +
> +    isoImage.bootContents = mkOption {
> +      example = literalExpression ''
> +        [ { source = ./your-custom-efi-app.efi;
> +            target = "EFI/boot/your-custom-efi-app.efi";
> +          }

```suggestion
        } ]
```
Let's keep that compact
