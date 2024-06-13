From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpv-unwrapped: fix build on x86_64-darwin
Date: Thu, 13 Jun 2024 03:41:45 +0000
Message-ID: <319273.rc1637465068@nixpkgs.nixlore.dev>
In-Reply-To: <319273.rc1636835049@nixpkgs.nixlore.dev>
References: <319273@nixpkgs.nixlore.dev> <319273.rc1636835049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319273#discussion_r1637465068
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/default.nix b/pkgs/applications/video/mpv/default.nix
> @@ -357,9 +354,7 @@ stdenv'.mkDerivation (finalAttrs: {
>      tests = {
>        inherit (nixosTests) mpv;
>  
> -      version = testers.testVersion {
> -        package = finalAttrs.finalPackage;
> -      };
> +      version = testers.testVersion { package = finalAttrs.finalPackage; };

Done
