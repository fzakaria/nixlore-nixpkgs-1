From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] deltachat-desktop: 1.46.1 -> 1.46.2
Date: Tue, 06 Aug 2024 21:56:43 +0000
Message-ID: <332706.rc1706155285@nixpkgs.nixlore.dev>
In-Reply-To: <332706.rc1706153596@nixpkgs.nixlore.dev>
References: <332706@nixpkgs.nixlore.dev> <332706.rc1706153596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332706#discussion_r1706155285
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libdeltachat/default.nix b/pkgs/development/libraries/libdeltachat/default.nix
> @@ -31,13 +31,13 @@ let
>    };
>  in stdenv.mkDerivation rec {
>    pname = "libdeltachat";
> -  version = "1.140.2";
> +  version = "1.142.1";

But we want to ship the exact version deltachat-desktop requires.
