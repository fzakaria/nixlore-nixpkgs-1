From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libjpeg_turbo: Add mingw support
Date: Fri, 02 Feb 2024 08:15:09 +0000
Message-ID: <285604.rc1475709555@nixpkgs.nixlore.dev>
In-Reply-To: <285604.patch.7f34f90a6678@nixpkgs.nixlore.dev>
References: <285604@nixpkgs.nixlore.dev> <285604.patch.7f34f90a6678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285604#discussion_r1475709555
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libjpeg-turbo/default.nix b/pkgs/development/libraries/libjpeg-turbo/default.nix
> @@ -10,7 +10,7 @@
>  , enableStatic ? stdenv.hostPlatform.isStatic
>  , enableShared ? !stdenv.hostPlatform.isStatic
>  
> -# for passthru.tests
> +  # for passthru.tests

not needed reformatting
