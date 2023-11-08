From: "MikaelFangel" <MikaelFangel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alire: add meta.mainProgram
Date: Wed, 08 Nov 2023 19:54:35 +0000
Message-ID: <266326.rc1387133385@nixpkgs.nixlore.dev>
In-Reply-To: <266326.patch.0fdec24519d9@nixpkgs.nixlore.dev>
References: <266326@nixpkgs.nixlore.dev> <266326.patch.0fdec24519d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266326#discussion_r1387133385
X-GitHub-Login: MikaelFangel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/alire/default.nix b/pkgs/development/tools/build-managers/alire/default.nix
> @@ -46,5 +46,7 @@ stdenv.mkDerivation (finalAttrs: {
>      license = lib.licenses.gpl3Only;
>      maintainers = with lib.maintainers; [ atalii ];
>      platforms = lib.platforms.unix;
> +

```suggestion
```
