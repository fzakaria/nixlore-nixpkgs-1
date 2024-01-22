From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maltego: apply review comments from maltego init PR
Date: Mon, 22 Jan 2024 00:41:51 +0000
Message-ID: <278604.rc1461243692@nixpkgs.nixlore.dev>
In-Reply-To: <278604.rc1461241940@nixpkgs.nixlore.dev>
References: <278604@nixpkgs.nixlore.dev> <278604.rc1461241940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278604#discussion_r1461243692
X-GitHub-Login: D3vil0p3r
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

Mmm why removing `icon` attribute?
