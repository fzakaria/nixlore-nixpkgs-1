From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] exiv2: 0.28.0 -> 0.28.1
Date: Fri, 10 Nov 2023 02:48:07 +0000
Message-ID: <266341.rc1388813418@nixpkgs.nixlore.dev>
In-Reply-To: <266341.patch.dd14fdd6b258@nixpkgs.nixlore.dev>
References: <266341@nixpkgs.nixlore.dev> <266341.patch.dd14fdd6b258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266341#discussion_r1388813418
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/photoqt/default.nix b/pkgs/applications/graphics/photoqt/default.nix
> @@ -30,8 +30,13 @@ stdenv.mkDerivation rec {
>      hash = "sha256-kVf9+zI9rtEMmS0N4qrN673T/1fnqfcV3hQPnMXMLas=";
>    };
>  
> +  postPatch = ''

That's basically https://gitlab.com/lspies/photoqt/-/commit/23e03360adefebadbccfb4ac4f1628caeea216f7. Does the patch apply cleanly here?
