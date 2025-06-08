From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.geopandas: 1.0.1 -> 1.1.0
Date: Sun, 08 Jun 2025 19:39:36 +0000
Message-ID: <413686.rc2134808412@nixpkgs.nixlore.dev>
In-Reply-To: <413686.patch.41b6c9d34b04@nixpkgs.nixlore.dev>
References: <413686@nixpkgs.nixlore.dev> <413686.patch.41b6c9d34b04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413686#discussion_r2134808412
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/geopandas/default.nix b/pkgs/development/python-modules/geopandas/default.nix
> @@ -28,16 +28,16 @@
> [...]
> +  disabled = pythonOlder "3.10";
>  
>    src = fetchFromGitHub {
>      owner = "geopandas";
>      repo = "geopandas";
>      tag = "v${version}";
> -    hash = "sha256-SZizjwkx8dsnaobDYpeQm9jeXZ4PlzYyjIScnQrH63Q=";
> +    hash = "sha256-2I7WciuIJqLVq6XaJBc1MWOaeOs2KtOT6SHtN732GTA=";

```
error: hash mismatch in fixed-output derivation '/nix/store/54hzafk3q22xszrw6a3win85314a0j8x-source.drv':
         specified: sha256-2I7WciuIJqLVq6XaJBc1MWOaeOs2KtOT6SHtN732GTA=
            got:    sha256-P8vg5T28LXirwX8d6XKa2t4QNnMM60VHnFb2LZ+dM3Q=
```
