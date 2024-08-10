From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.dkjson: fix hashes
Date: Sat, 10 Aug 2024 22:37:09 +0000
Message-ID: <333779.rc1712782881@nixpkgs.nixlore.dev>
In-Reply-To: <333779.patch.0c2db3c06f09@nixpkgs.nixlore.dev>
References: <333779@nixpkgs.nixlore.dev> <333779.patch.0c2db3c06f09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333779#discussion_r1712782881
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lua-modules/generated-packages.nix b/pkgs/development/lua-modules/generated-packages.nix
> @@ -418,11 +418,11 @@ buildLuarocksPackage {
> [...]
>      url    = "mirror://luarocks/dkjson-2.8-1.rockspec";
> -    sha256 = "060410qpbsvmw2kwbkwh5ivcpnqqcbmcj4dxhf8hvjgvwljsrdka";
> +    sha256 = "sha256-arasJeX7yQ2Rg70RyepiGNvLdiyQz8Wn4HXrdTEIBBg=";
>    }).outPath;
>    src = fetchurl {
>      url    = "http://dkolf.de/dkjson-lua/dkjson-2.8.tar.gz";
> -    sha256 = "0js9z5ja3ws1i9gj2m673459rwm0gadxbf86mcif7d8286h61yh9";
> +    sha256 = "sha256-JOjNO+uRwchh63uz+8m9QYu/+a1KpdBHGBYlgjajFTI=";

ditto

```suggestion
    hash = "sha256-JOjNO+uRwchh63uz+8m9QYu/+a1KpdBHGBYlgjajFTI=";
```
