From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hpx: 1.8.1 -> 1.9.1
Date: Mon, 15 Jan 2024 23:18:18 +0000
Message-ID: <281144.rc1452795144@nixpkgs.nixlore.dev>
In-Reply-To: <281144.patch.35164de0d152@nixpkgs.nixlore.dev>
References: <281144@nixpkgs.nixlore.dev> <281144.patch.35164de0d152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281144#discussion_r1452795144
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/hpx/default.nix b/pkgs/development/libraries/hpx/default.nix
> @@ -1,18 +1,29 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "STEllAR-GROUP";
>      repo = "hpx";
> -    rev = version;
> -    sha256 = "sha256-YJ4wHaPE5E6ngUAYrQB1SkW4IoHW71tUDKKNANVA9Xw=";
> +    rev = "v${version}";
> +    sha256 = "sha256-1gLDwgCqv+3+rOSG7a3fFsnjqfKpnPpWnBmrW+z+jWw=";

```suggestion
    hash = "sha256-1gLDwgCqv+3+rOSG7a3fFsnjqfKpnPpWnBmrW+z+jWw=";
```
