From: "staticssleever668" <staticssleever668@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] strawberry: 1.1.3 -> 1.2.2
Date: Sat, 30 Nov 2024 08:56:04 +0000
Message-ID: <358024.rc1864168378@nixpkgs.nixlore.dev>
In-Reply-To: <358024.rc1864034870@nixpkgs.nixlore.dev>
References: <358024@nixpkgs.nixlore.dev> <358024.rc1864034870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358024#discussion_r1864168378
X-GitHub-Login: staticssleever668
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/strawberry/default.nix b/pkgs/applications/audio/strawberry/default.nix
> @@ -60,52 +56,56 @@ stdenv.mkDerivation rec {
> [...]
> +      libXdmcp
> +      libcdio
> +      libebur128
> +      libidn2
> +      libmtp
> +      libpthreadstubs
> +      libtasn1
> +      pcre

I deleted pcre dependency altogether now, as strawberry doesn't mention it anywhere in it's code outside of dist scripts for MacOS and Windows. Seems to be working fine.
