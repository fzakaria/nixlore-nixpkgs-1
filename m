From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnum4: 1.4.19 -> 1.4.20 (take 2)
Date: Tue, 17 Jun 2025 10:15:17 +0000
Message-ID: <417460.rc2151890314@nixpkgs.nixlore.dev>
In-Reply-To: <417460.patch.434fce63ce93@nixpkgs.nixlore.dev>
References: <417460@nixpkgs.nixlore.dev> <417460.patch.434fce63ce93@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417460#discussion_r2151890314
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gn/gnum4/package.nix b/pkgs/by-name/gn/gnum4/package.nix
> @@ -11,15 +11,13 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "gnum4";
> -  version = "1.4.19";
> +  version = "1.4.20";
>  
>    src = fetchurl {
>      url = "mirror://gnu/m4/m4-${version}.tar.bz2";

```suggestion
    url = "mirror://gnu/m4/m4-${finalAttrs.version}.tar.bz2";
```
