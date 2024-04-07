From: "ludat" <ludat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] megasync: 4.9.0.0 -> 4.9.1.0
Date: Sun, 07 Apr 2024 17:43:52 +0000
Message-ID: <302394.rc1555017987@nixpkgs.nixlore.dev>
In-Reply-To: <302394.patch.efee52f8e372@nixpkgs.nixlore.dev>
References: <302394@nixpkgs.nixlore.dev> <302394.patch.efee52f8e372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302394#discussion_r1555017987
X-GitHub-Login: ludat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/megasync/default.nix b/pkgs/applications/misc/megasync/default.nix
> @@ -98,7 +95,7 @@ mkDerivation rec {
>      "--with-cryptopp"
>      "--with-curl"
>      "--with-ffmpeg"
> -    "--with-freeimage"
> +    "--without-freeimage"

Is this necessary? seems like disabling freeimage has to be done in too many places :thinking:
