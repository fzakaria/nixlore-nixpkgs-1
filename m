From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stretchly: 1.8.1 -> 1.15.1
Date: Mon, 29 Jan 2024 06:47:06 +0000
Message-ID: <283607.rc1469139187@nixpkgs.nixlore.dev>
In-Reply-To: <283607.patch.062e80bc590a@nixpkgs.nixlore.dev>
References: <283607@nixpkgs.nixlore.dev> <283607.patch.062e80bc590a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283607#discussion_r1469139187
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/stretchly/default.nix b/pkgs/applications/misc/stretchly/default.nix
> @@ -11,11 +11,11 @@
> [...]
>    pname = "stretchly";
> -  version = "1.8.1";
> +  version = "1.15.1";
>  
>    src = fetchurl {
>      url = "https://github.com/hovancik/stretchly/releases/download/v${version}/stretchly-${version}.tar.xz";
> -    sha256 = "sha256-/v74vDGxD5iiOPeBXPAaV42JpyBjeJSO/Lk88pCkDng=";
> +    sha256 = "sha256-suTH6o7vtUr2DidPXAwqrya5/WukQOFmS/34LaiWDBs=";

```suggestion
    hash = "sha256-suTH6o7vtUr2DidPXAwqrya5/WukQOFmS/34LaiWDBs=";
```
