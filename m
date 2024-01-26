From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maltego: apply review comments from maltego init PR
Date: Fri, 26 Jan 2024 18:31:10 +0000
Message-ID: <278604.rc1468000319@nixpkgs.nixlore.dev>
In-Reply-To: <278604.rc1461241940@nixpkgs.nixlore.dev>
References: <278604@nixpkgs.nixlore.dev> <278604.rc1461241940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278604#discussion_r1468000319
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/maltego/package.nix b/pkgs/by-name/ma/maltego/package.nix
> @@ -20,16 +20,16 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  desktopItems = [
>      (makeDesktopItem {
> -      name = finalAttrs.pname;
> +      name = "maltego";
>        desktopName = "Maltego";
> -      exec = finalAttrs.meta.mainProgram;
> -      icon = finalAttrs.pname;
> +      exec = "maltego";

```nix
      exec = finalAttrs.meta.mainProgram;
```
I feel having is preferable and if no one else says hard no with a good reason I would like to keep it as is.
