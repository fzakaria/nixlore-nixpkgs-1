From: "accelbread" <accelbread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zile: Fix build
Date: Sun, 12 Jan 2025 19:04:32 +0000
Message-ID: <373100.rc1912517209@nixpkgs.nixlore.dev>
In-Reply-To: <373100.rc1912430564@nixpkgs.nixlore.dev>
References: <373100@nixpkgs.nixlore.dev> <373100.rc1912430564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373100#discussion_r1912517209
X-GitHub-Login: accelbread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zi/zile/package.nix b/pkgs/by-name/zi/zile/package.nix
> @@ -41,7 +41,7 @@ stdenv.mkDerivation rec {
>    # fiddle with the terminal.
>    doCheck = false;
>  
> -  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isClang "-Wno-error=incompatible-function-pointer-types";

Not sure. I ran nixpkgs-review so if something was using it with clang, then probably?

Is there a nixpkgs output that builds it with clang?
