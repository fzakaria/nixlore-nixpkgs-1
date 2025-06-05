From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yuview: 2.13 -> 2.14
Date: Thu, 05 Jun 2025 02:43:59 +0000
Message-ID: <414111.rc2127833355@nixpkgs.nixlore.dev>
In-Reply-To: <414111.patch.feda583a3432@nixpkgs.nixlore.dev>
References: <414111@nixpkgs.nixlore.dev> <414111.patch.feda583a3432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414111#discussion_r2127833355
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/yuview/default.nix b/pkgs/applications/video/yuview/default.nix
> @@ -26,7 +26,7 @@ stdenv.mkDerivation rec {
>  
>    enableParallelBuilding = true;
>  
> -  meta = with lib; {
> +  meta = {

```suggestion
  meta = {
    changelog = "https://github.com/IENT/YUView/releases/tag/${finalAttrs.src.tag}"
```
