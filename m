From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] coreutils: Fix build on native FreeBSD
Date: Fri, 17 May 2024 07:23:24 +0000
Message-ID: <311764.rc1604466731@nixpkgs.nixlore.dev>
In-Reply-To: <311764.patch.6ece60868932@nixpkgs.nixlore.dev>
References: <311764@nixpkgs.nixlore.dev> <311764.patch.6ece60868932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311764#discussion_r1604466731
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/coreutils/default.nix b/pkgs/tools/misc/coreutils/default.nix
> @@ -98,8 +98,8 @@ stdenv.mkDerivation rec {
>    outputs = [ "out" "info" ];
>    separateDebugInfo = true;
>  
> +  # autoreconfHook is due to patch, normally only needed for cygwin
>    nativeBuildInputs = [
> -    # autoreconfHook is due to patch, normally only needed for cygwin
>      autoreconfHook

This hunk can be dropped.
