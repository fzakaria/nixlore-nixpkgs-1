From: "RGBCube" <RGBCube@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gruvbox-plus-icons: unstable-2023-12-07 -> 5.3.1
Date: Mon, 22 Apr 2024 12:26:51 +0000
Message-ID: <305716.rc1574669731@nixpkgs.nixlore.dev>
In-Reply-To: <305716.patch.23211a90d8f7@nixpkgs.nixlore.dev>
References: <305716@nixpkgs.nixlore.dev> <305716.patch.23211a90d8f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305716#discussion_r1574669731
X-GitHub-Login: RGBCube
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/gruvbox-plus-icons/package.nix b/pkgs/by-name/gr/gruvbox-plus-icons/package.nix
> @@ -8,15 +8,15 @@
>  , hicolor-icon-theme
>  }:
>  
> -stdenvNoCC.mkDerivation {
> +stdenvNoCC.mkDerivation rec {

```suggestion
stdenvNoCC.mkDerivation (finalAttrs: {
```

Use a lambda here to refer to the final attrs here please
