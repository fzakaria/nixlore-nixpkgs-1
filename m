From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] proj: 9.4.1 -> 9.5.0
Date: Mon, 16 Sep 2024 00:40:58 +0000
Message-ID: <342166.rc1760419955@nixpkgs.nixlore.dev>
In-Reply-To: <342166.patch.38a6e6007eab@nixpkgs.nixlore.dev>
References: <342166@nixpkgs.nixlore.dev> <342166.patch.38a6e6007eab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342166#discussion_r1760419955
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/proj/default.nix b/pkgs/development/libraries/proj/default.nix
> @@ -67,7 +67,7 @@ stdenv.mkDerivation (finalAttrs: {
>    };
>  
>    meta = with lib; {
> -    changelog = "https://github.com/OSGeo/PROJ/blob/${finalAttrs.src.rev}/NEWS";
> +    changelog = "https://github.com/OSGeo/PROJ/releases/tag/${finalAttrs.src.rev}";

```suggestion
    changelog = "https://github.com/OSGeo/PROJ/blob/${finalAttrs.src.rev}/NEWS.md";
```
