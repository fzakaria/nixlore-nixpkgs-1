From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pcsx2: 1.7.5587 -> 1.7.5779
Date: Thu, 06 Jun 2024 01:47:59 +0000
Message-ID: <305509.rc1628637113@nixpkgs.nixlore.dev>
In-Reply-To: <305509.patch.f66076f374bf@nixpkgs.nixlore.dev>
References: <305509@nixpkgs.nixlore.dev> <305509.patch.f66076f374bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305509#discussion_r1628637113
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pc/pcsx2/package.nix b/pkgs/by-name/pc/pcsx2/package.nix
> @@ -132,9 +144,9 @@ llvmPackages_17.stdenv.mkDerivation rec {
>        PC, with many additional features and benefits.
>      '';
>      homepage = "https://pcsx2.net";
> -    license = with licenses; [ gpl3 lgpl3 ];
> +    license = with licenses; [ gpl3Plus lgpl3Plus ];
>      maintainers = with maintainers; [ hrdinka govanify ];
>      mainProgram = "pcsx2-qt";
>      platforms = platforms.x86_64;

Just per curiousity,  what about setting this as Linux?
