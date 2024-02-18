From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ibus: 1.5.28 -> 1.5.29
Date: Sun, 18 Feb 2024 22:13:31 +0000
Message-ID: <277423.rc1493858327@nixpkgs.nixlore.dev>
In-Reply-To: <277423.patch.ee063453f4b6@nixpkgs.nixlore.dev>
References: <277423@nixpkgs.nixlore.dev> <277423.patch.ee063453f4b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277423#discussion_r1493858327
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/ibus/default.nix b/pkgs/tools/inputmethods/ibus/default.nix
> @@ -154,6 +146,7 @@ stdenv.mkDerivation rec {
>      isocodes
>      json-glib
>      libnotify
> +    libdbusmenu-gtk3

The upstream for this dependency is [basically dead](https://launchpad.net/libdbusmenu) and in the past we wanted to [get rid of it](https://github.com/NixOS/nixpkgs/issues/96420) in favour of Debian forks. But it looks like that is now [dead as well](https://github.com/AyatanaIndicators/libdbusmenu) 🤷‍♀️
