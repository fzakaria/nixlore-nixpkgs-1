From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] {gst_all_1.*,python3Packages.gst-python}: 1.24.7 -> 1.24.9
Date: Sat, 14 Dec 2024 18:59:52 +0000
Message-ID: <358564.rc1885357848@nixpkgs.nixlore.dev>
In-Reply-To: <358564.patch.6b2ccac89c79@nixpkgs.nixlore.dev>
References: <358564@nixpkgs.nixlore.dev> <358564.patch.6b2ccac89c79@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358564#discussion_r1885357848
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gst-python/default.nix b/pkgs/development/python-modules/gst-python/default.nix
> @@ -25,8 +25,8 @@ buildPythonPackage rec {
>    ];
>  
>    src = fetchurl {
> -    url = "https://gstreamer.freedesktop.org/src/gst-python/${pname}-${version}.tar.xz";
> -    hash = "sha256-bD7gKyDICobiQkWwYQLa4A4BdobydAdib0TcA6w8pTo=";
> +    url = "https://gstreamer.freedesktop.org/src/gst-python/gst-python-${version}.tar.xz";

I don't expect there was a reason to get rid of the `${pname}`?
