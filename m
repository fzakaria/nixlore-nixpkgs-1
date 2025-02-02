From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] onnxruntime: 1.18.1 -> 1.20.1; eigen: 3.4.0 -> 3.4.0-unstable-2022-05-19
Date: Sun, 02 Feb 2025 15:49:45 +0000
Message-ID: <364362.rc1938522021@nixpkgs.nixlore.dev>
In-Reply-To: <364362.rc1924007321@nixpkgs.nixlore.dev>
References: <364362@nixpkgs.nixlore.dev> <364362.rc1924007321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364362#discussion_r1938522021
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/mbrola/default.nix b/pkgs/applications/audio/mbrola/default.nix
> @@ -44,6 +44,7 @@ let
>      '';
>  
>      meta = meta // {
> +      broken = stdenv.isDarwin; # https://github.com/numediart/MBROLA/issues/9

Thanks!
