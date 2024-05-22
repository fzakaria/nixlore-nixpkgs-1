From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pywlroots: 0.16.8 -> 0.17.0, python3Packages.qtile: 0.25.0 -> 0.26.0, python3Packages.qtile-extras: 0.25.0 -> 0.26.0
Date: Wed, 22 May 2024 13:48:50 +0000
Message-ID: <313604.rc1609998940@nixpkgs.nixlore.dev>
In-Reply-To: <313604.patch.e36811bdcf3e@nixpkgs.nixlore.dev>
References: <313604@nixpkgs.nixlore.dev> <313604.patch.e36811bdcf3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313604#discussion_r1609998940
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qtile/default.nix b/pkgs/development/python-modules/qtile/default.nix
> @@ -70,6 +71,7 @@ buildPythonPackage rec {
>      dbus-next
>      dbus-python
>      iwlib
> +    libcst
>      mpd2
>      psutil
>      pulsectl-asyncio

I think based on the code pytz is preferred over dateutil https://github.com/qtile/qtile/blob/e4b4bb8b6f2c07570b049e7e9171f5ce6da0625c/libqtile/widget/clock.py#L39
