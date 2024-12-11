From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/44] Enable NixOS cross-compiling from aarch64-linux to x86_64-linux and vice versa
Date: Wed, 11 Dec 2024 20:02:12 +0000
Message-ID: <363935.rc1880840416@nixpkgs.nixlore.dev>
In-Reply-To: <363935.patch.7ec0c1e398bf@nixpkgs.nixlore.dev>
References: <363935@nixpkgs.nixlore.dev> <363935.patch.7ec0c1e398bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363935#discussion_r1880840416
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-disk-image.nix b/nixos/lib/make-disk-image.nix
> @@ -327,9 +327,11 @@ let format' = format; in let
>        nixos-enter
>        nix
>        systemdMinimal
> +      coreutils
> +      findutils
> +      util-linux

```suggestion
```
This is already listed above
