From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onedrive: patch to fix openssl error
Date: Sat, 07 Dec 2024 03:59:49 +0000
Message-ID: <362601.rc1874240831@nixpkgs.nixlore.dev>
In-Reply-To: <362601.patch.9b05844dc88d@nixpkgs.nixlore.dev>
References: <362601@nixpkgs.nixlore.dev> <362601.patch.9b05844dc88d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362601#discussion_r1874240831
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/on/onedrive/package.nix b/pkgs/by-name/on/onedrive/package.nix
> @@ -17,7 +18,7 @@
>  
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "onedrive";
> -  version = "2.5.3";
> +  version = "2.5.3-1";

```suggestion
  version = "2.5.3";
```

We aren't Arch Linux. This will break `src` below.
