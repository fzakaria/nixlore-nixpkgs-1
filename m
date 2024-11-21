From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nicotine-plus: 3.3.5 -> 3.3.6
Date: Thu, 21 Nov 2024 18:30:33 +0000
Message-ID: <356319.rc1852659231@nixpkgs.nixlore.dev>
In-Reply-To: <356319.patch.903651eba2c5@nixpkgs.nixlore.dev>
References: <356319@nixpkgs.nixlore.dev> <356319.patch.903651eba2c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356319#discussion_r1852659231
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nicotine-plus/package.nix b/pkgs/by-name/ni/nicotine-plus/package.nix
> @@ -1,42 +1,51 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "nicotine-plus";
>      repo = "nicotine-plus";
>      rev = "refs/tags/${version}";
> -    hash = "sha256-6tA3d+QX2ArDH4aeWZNKuIXe3Sk32JaFe8d0C8G9Akc=";
> +    hash = "sha256-je3hyxbF9wKW2gvHoDp712EJxBxooS2z0pQM57WDdOk=";
>    };

```suggestion
  build-system = [ python3Packages.setuptools ];
```
