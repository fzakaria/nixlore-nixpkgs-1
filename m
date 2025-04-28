From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] suricata: switch from hyperscan to vectorscan
Date: Mon, 28 Apr 2025 17:27:37 +0000
Message-ID: <402330.rc2064150624@nixpkgs.nixlore.dev>
In-Reply-To: <402330.rc2062689721@nixpkgs.nixlore.dev>
References: <402330@nixpkgs.nixlore.dev> <402330.rc2062689721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402330#discussion_r2064150624
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/suricata/package.nix b/pkgs/by-name/su/suricata/package.nix
> @@ -121,13 +120,11 @@ stdenv.mkDerivation rec {
>        "--enable-unix-socket"
>        "--localstatedir=/var"
>        "--sysconfdir=/etc"
> +      "--with-libhs-includes=${vectorscan}/include/hs"

Done (and `getLib` for the library below)
