From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openems: unstable-2020-02-15 -> 0.0.36
Date: Mon, 04 Dec 2023 02:24:51 +0000
Message-ID: <266961.rc1413302362@nixpkgs.nixlore.dev>
In-Reply-To: <266961.patch.d7632d8a73a2@nixpkgs.nixlore.dev>
References: <266961@nixpkgs.nixlore.dev> <266961.patch.d7632d8a73a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266961#discussion_r1413302362
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/csxcad/default.nix b/pkgs/applications/science/electronics/csxcad/default.nix
> @@ -13,13 +13,13 @@
> [...]
> +  version = "v0.6.3";
>  
>    src = fetchFromGitHub {
>      owner = "thliebig";
>      repo = "CSXCAD";
> -    rev = "cd9decb4d9cebe3c8bf115e2c0ee73f730f22da1";
> -    sha256 = "1604amhvp7dm8ych7gwzxwawqvb9hpjglk5ffd4qm0y3k6r89arn";
> +    rev = "v0.6.3";

```suggestion
    rev = "v${version}";
```
