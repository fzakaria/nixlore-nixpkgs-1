From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ibus-engines.bamboo: 0.8.2-rc18 -> 0.8.4-rc3
Date: Sun, 26 May 2024 13:21:42 +0000
Message-ID: <313316.rc1615201785@nixpkgs.nixlore.dev>
In-Reply-To: <313316.patch.6536fbb14550@nixpkgs.nixlore.dev>
References: <313316@nixpkgs.nixlore.dev> <313316.patch.6536fbb14550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313316#discussion_r1615201785
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/ibus-engines/ibus-bamboo/default.nix b/pkgs/tools/inputmethods/ibus-engines/ibus-bamboo/default.nix
> @@ -52,6 +43,6 @@ stdenv.mkDerivation rec {
>      homepage = "https://github.com/BambooEngine/ibus-bamboo";
>      license = licenses.gpl3;
>      platforms = platforms.linux;
> -    maintainers = with maintainers; [ superbo ];
> +    maintainers = with maintainers; [ astronaut0212 ];

You could remove SuperBo from [`maintainers-list.nix`] as well, as they don't seem to be listed as maintaining anything else.

[`maintainers-list.nix`]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/maintainer-list.nix
