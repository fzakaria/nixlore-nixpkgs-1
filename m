From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos-rebuild: Fix quoting in build-image output, improve docs
Date: Mon, 14 Apr 2025 10:21:15 +0000
Message-ID: <398529.rc2041856434@nixpkgs.nixlore.dev>
In-Reply-To: <398529.patch.abed08740321@nixpkgs.nixlore.dev>
References: <398529@nixpkgs.nixlore.dev> <398529.patch.abed08740321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398529#discussion_r2041856434
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/installation/building-images-via-nixos-rebuild-build-image.chapter.md b/nixos/doc/manual/installation/building-images-via-nixos-rebuild-build-image.chapter.md
> @@ -2,15 +2,26 @@
> [...]
> +Done. The disk image can be found in /nix/store/[hash]-nixos-image-amazon-25.05pre-git-x86_64-linux/nixos-image-amazon-25.05pre-git-x86_64-linux.vpc
>  ```
>  
>  To get a list of all variants available, run `nixos-rebuild build-image` without arguments.
>  
> +## Customize specific image variants {#sec-image-nixos-rebuild-build-image-customize}
> +
> +The `image.modules` option can be used to set specific options per image variant, in a similar fashion as [specialisations](options.html#opt-specialisation) for generic nixos configurations.

```suggestion
The `image.modules` option can be used to set specific options per image variant, in a similar fashion as [specialisations](options.html#opt-specialisation) for generic NixOS configurations.
```
