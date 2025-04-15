From: "mjoerg" <mjoerg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calibre: 8.1.1 -> 8.2.100
Date: Tue, 15 Apr 2025 13:46:46 +0000
Message-ID: <397870.rc2044586317@nixpkgs.nixlore.dev>
In-Reply-To: <397870.patch.c966c23abdc4@nixpkgs.nixlore.dev>
References: <397870@nixpkgs.nixlore.dev> <397870.patch.c966c23abdc4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397870#discussion_r2044586317
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/calibre/package.nix b/pkgs/by-name/ca/calibre/package.nix
> @@ -35,11 +35,11 @@
> [...]
>    pname = "calibre";
> -  version = "8.1.1";
> +  version = "8.2.1";
>  
>    src = fetchurl {
>      url = "https://download.calibre-ebook.com/${finalAttrs.version}/calibre-${finalAttrs.version}.tar.xz";
> -    hash = "sha256-lz+QlrajIjA2uvo6Iomejk9Y+djDjUNPAd5BZT3Dz5Y=";
> +    hash = "sha256-rHPzlARrzfzoXPVv6zFLv1yDIS1uWrc4n67X1BlmQ94=";

```suggestion
    hash = "sha256-lUHnaorIUwoac1YgYimxF8KTJOPSUiJg5BKC+hFy0lc=";
```
