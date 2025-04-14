From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos-rebuild: Fix quoting in build-image output, improve docs
Date: Mon, 14 Apr 2025 10:21:43 +0000
Message-ID: <398529.rc2041857099@nixpkgs.nixlore.dev>
In-Reply-To: <398529.patch.abed08740321@nixpkgs.nixlore.dev>
References: <398529@nixpkgs.nixlore.dev> <398529.patch.abed08740321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398529#discussion_r2041857099
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/installation/building-images-via-nixos-rebuild-build-image.chapter.md b/nixos/doc/manual/installation/building-images-via-nixos-rebuild-build-image.chapter.md
> @@ -2,15 +2,26 @@
> [...]
>  
>  To get a list of all variants available, run `nixos-rebuild build-image` without arguments.
>  
> +## Customize specific image variants {#sec-image-nixos-rebuild-build-image-customize}
> +
> +The `image.modules` option can be used to set specific options per image variant, in a similar fashion as [specialisations](options.html#opt-specialisation) for generic nixos configurations.
> +
> +E.g. images for the cloud provider Linode use `grub2` as a bootloader by default. If you are using `systemd-boot` on other platforms and want to disable it for Linode onlz, you could use the following options:

```suggestion
E.g. images for the cloud provider Linode use `grub2` as a bootloader by default. If you are using `systemd-boot` on other platforms and want to disable it for Linode only, you could use the following options:
```

Again, this should be an example block.
