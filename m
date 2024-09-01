From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Color transformation language init
Date: Sun, 01 Sep 2024 19:10:21 +0000
Message-ID: <338697.rc1740179519@nixpkgs.nixlore.dev>
In-Reply-To: <338697.patch.4539588dd5b2@nixpkgs.nixlore.dev>
References: <338697@nixpkgs.nixlore.dev> <338697.patch.4539588dd5b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338697#discussion_r1740179519
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/art/package.nix b/pkgs/by-name/ar/art/package.nix
> @@ -42,28 +56,45 @@ stdenv.mkDerivation rec {
> [...]
> +    libselinux
> +    libsepol
> +    libthai
> +    libdatrie
> +    lerc
> +    libxkbcommon
> +    libepoxy
> +    xorg.libXtst

```suggestion
    libXtst
```
