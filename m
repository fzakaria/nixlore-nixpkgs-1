From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fractal: 4.4.2 -> 5
Date: Sat, 25 Nov 2023 16:03:06 +0000
Message-ID: <269852.rc1405155142@nixpkgs.nixlore.dev>
In-Reply-To: <269852.rc1405144409@nixpkgs.nixlore.dev>
References: <269852@nixpkgs.nixlore.dev> <269852.rc1405144409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269852#discussion_r1405155142
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/fractal/default.nix b/pkgs/applications/networking/instant-messengers/fractal/default.nix
> @@ -95,8 +81,8 @@ stdenv.mkDerivation rec {
>    meta = with lib; {
>      description = "Matrix group messaging app";
>      homepage = "https://gitlab.gnome.org/GNOME/fractal";
> -    license = licenses.gpl3;
> -    maintainers = teams.gnome.members ++ (with maintainers; [ dtzWill ]);
> -    platforms = platforms.unix;
> +    license = licenses.gpl3Only;

It's only a GPL 3.0 license. The "or later" part needs to be declared in a license header. https://spdx.org/licenses/GPL-3.0-or-later.html#licenseHeader
