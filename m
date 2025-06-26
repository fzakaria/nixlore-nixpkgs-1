From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xplorer: use cargo-tauri.hook, fix icon loading
Date: Thu, 26 Jun 2025 20:42:54 +0000
Message-ID: <407130.rc2169968753@nixpkgs.nixlore.dev>
In-Reply-To: <407130.patch.e848b507818d@nixpkgs.nixlore.dev>
References: <407130@nixpkgs.nixlore.dev> <407130.patch.e848b507818d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407130#discussion_r2169968753
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xp/xplorer/package.nix b/pkgs/by-name/xp/xplorer/package.nix
> @@ -1,98 +1,82 @@
> [...]
> -rustPlatform.buildRustPackage {
> -  inherit version src pname;
> -
> -  sourceRoot = "${src.name}/src-tauri";
> +  cargoRoot = "src-tauri";
> +  buildAndTestSubdir = "src-tauri";
>  
>    useFetchCargoVendor = true;

No longer needed
```suggestion
```
