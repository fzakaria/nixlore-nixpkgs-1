From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lscolors: 0.15.0 -> 0.16.0
Date: Fri, 01 Dec 2023 03:22:25 +0000
Message-ID: <271331.rc1411557782@nixpkgs.nixlore.dev>
In-Reply-To: <271331.patch.6b60e11e69cf@nixpkgs.nixlore.dev>
References: <271331@nixpkgs.nixlore.dev> <271331.patch.6b60e11e69cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271331#discussion_r1411557782
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/lscolors/default.nix b/pkgs/applications/misc/lscolors/default.nix
> @@ -2,14 +2,14 @@
> [...]
>    pname = "lscolors";
> -  version = "0.15.0";
> +  version = "0.16.0";
>  
>    src = fetchCrate {
>      inherit version pname;
> -    sha256 = "sha256-C7aM9jlChRwPvYnBjLbV+sfbTHDVVi6evIR5PvT9jN4=";
> +    sha256 = "sha256-gLtQIqdU6syTo+Z+P59kIpwEtiGCr/DOom9+jA8Uq98=";

```suggestion
    hash = "sha256-gLtQIqdU6syTo+Z+P59kIpwEtiGCr/DOom9+jA8Uq98=";
```
