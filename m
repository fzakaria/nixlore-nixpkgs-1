From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libguestfs: 1.54.0 -> 1.54.1
Date: Thu, 27 Feb 2025 12:11:26 +0000
Message-ID: <385519.rc1973458556@nixpkgs.nixlore.dev>
In-Reply-To: <385519.patch.9600480a2f12@nixpkgs.nixlore.dev>
References: <385519@nixpkgs.nixlore.dev> <385519.patch.9600480a2f12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385519#discussion_r1973458556
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libguestfs/package.nix b/pkgs/by-name/li/libguestfs/package.nix
> @@ -48,11 +48,11 @@ assert appliance == null || lib.isDerivation appliance;
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "libguestfs";
>  
> -  version = "1.54.0";
> +  version = "1.54.1";
>  
>    src = fetchurl {
>      url = "https://libguestfs.org/download/${lib.versions.majorMinor finalAttrs.version}-stable/${finalAttrs.pname}-${finalAttrs.version}.tar.gz";

```suggestion
    url = "https://libguestfs.org/download/${lib.versions.majorMinor finalAttrs.version}-stable/libguestfs-${finalAttrs.version}.tar.gz";
```
