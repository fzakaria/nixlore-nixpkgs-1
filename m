From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sipp: 3.6.1 -> 3.7.3-unstable-2025-01-22
Date: Thu, 30 Jan 2025 13:40:18 +0000
Message-ID: <377965.rc1935630509@nixpkgs.nixlore.dev>
In-Reply-To: <377965.patch.72dd50b0ee7a@nixpkgs.nixlore.dev>
References: <377965@nixpkgs.nixlore.dev> <377965.patch.72dd50b0ee7a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377965#discussion_r1935630509
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/sipp/package.nix b/pkgs/by-name/si/sipp/package.nix
> @@ -10,45 +10,45 @@
>    lksctp-tools,
>  }:
>  
> -stdenv.mkDerivation rec {
> -  version = "3.6.1";
> +stdenv.mkDerivation {

move to finalAttrs pattern while we're at it
