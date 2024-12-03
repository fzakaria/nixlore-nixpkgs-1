From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.cryptodev: 1.13 -> 1.14
Date: Tue, 03 Dec 2024 16:40:06 +0000
Message-ID: <359871.rc1868058778@nixpkgs.nixlore.dev>
In-Reply-To: <359871.patch.5c2af8e353dd@nixpkgs.nixlore.dev>
References: <359871@nixpkgs.nixlore.dev> <359871.patch.5c2af8e353dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359871#discussion_r1868058778
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/cryptodev/default.nix b/pkgs/os-specific/linux/cryptodev/default.nix
> @@ -2,28 +2,20 @@
> [...]
>    kernel ? false,
>  }:
>  
> -stdenv.mkDerivation rec {
> -  pname = "cryptodev-linux-1.13";
> -  name = "${pname}-${kernel.version}";
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "cryptodev-linux-1.14";

```suggestion
  pname = "cryptodev-linux";
  version = "1.14";
```
