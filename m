From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nawk: 20230911 -> 20240311
Date: Mon, 18 Mar 2024 10:03:17 +0000
Message-ID: <295425.rc1528241386@nixpkgs.nixlore.dev>
In-Reply-To: <295425.patch.ddb8aedc2c27@nixpkgs.nixlore.dev>
References: <295425@nixpkgs.nixlore.dev> <295425.patch.ddb8aedc2c27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295425#discussion_r1528241386
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/nawk/package.nix b/pkgs/by-name/na/nawk/package.nix
> @@ -8,13 +8,13 @@
> [...]
>    pname = "nawk";
> -  version = "20230911";
> +  version = "20240311";
>  
>    src = fetchFromGitHub {
>      owner = "onetrueawk";
>      repo = "awk";
>      rev = "2ndEdition";

```suggestion
    rev = finalAttrs.version;
```
