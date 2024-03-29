From: "Rucadi" <Rucadi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revert "xz: 5.4.6 -> 5.6.1"
Date: Fri, 29 Mar 2024 16:39:08 +0000
Message-ID: <300028.rc1544681690@nixpkgs.nixlore.dev>
In-Reply-To: <300028.patch.f72123158996@nixpkgs.nixlore.dev>
References: <300028@nixpkgs.nixlore.dev> <300028.patch.f72123158996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300028#discussion_r1544681690
X-GitHub-Login: Rucadi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/compression/xz/default.nix b/pkgs/tools/compression/xz/default.nix
> @@ -11,11 +11,11 @@
> [...]
>    pname = "xz";
> -  version = "5.6.1";
> +  version = "5.4.6";
>  
>    src = fetchurl {
>      url = with finalAttrs; "https://github.com/tukaani-project/xz/releases/download/v${version}/xz-${version}.tar.bz2";
> -    hash = "sha256-0wBCJkmgEksRIWML5VnIkM7t8yZn1wZLgSiTMWbCF8g=";
> +    sha256 = "sha256-kThRsnTo4dMXgeyUnxwj6NvPDs9uc6JDbcIXad0+b0k=";

```suggestion
    hash = "sha256-kThRsnTo4dMXgeyUnxwj6NvPDs9uc6JDbcIXad0+b0k=";
```

Thank you for reverting this package, please, prefer using hash instead of sha256.
