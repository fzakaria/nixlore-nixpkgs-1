From: "caryoscelus" <caryoscelus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cataclysm-dda-git: remove incompatible patches, bump git
Date: Mon, 29 Jul 2024 13:54:07 +0000
Message-ID: <330693.rc1695284737@nixpkgs.nixlore.dev>
In-Reply-To: <330693.rc1695224026@nixpkgs.nixlore.dev>
References: <330693@nixpkgs.nixlore.dev> <330693.rc1695224026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330693#discussion_r1695284737
X-GitHub-Login: caryoscelus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/cataclysm-dda/git.nix b/pkgs/games/cataclysm-dda/git.nix
> @@ -22,24 +22,6 @@ let
>        inherit rev sha256;
>      };
>  
> -    patches = [
> -      # Unconditionally look for translation files in $out/share/locale
> -      ./locale-path.patch

ah, looks like i confused translations.cpp with translation.cpp, thought the corresponding lines were removed completely. my bad
