From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] megacmd: disable freeimage
Date: Sat, 02 Mar 2024 14:44:27 +0000
Message-ID: <292794.rc1509986966@nixpkgs.nixlore.dev>
In-Reply-To: <292794.patch.8d8b1c398650@nixpkgs.nixlore.dev>
References: <292794@nixpkgs.nixlore.dev> <292794.patch.8d8b1c398650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292794#discussion_r1509986966
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/megacmd/default.nix b/pkgs/applications/misc/megacmd/default.nix
> @@ -60,7 +60,7 @@ stdenv.mkDerivation rec {
>      "--with-cryptopp"
>      "--with-curl"
>      # "--with-ffmpeg"
> -    "--with-freeimage"
> +    "--without-freeimage"

Add a comment with the reason
