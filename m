From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] grass: pin to python 3.11
Date: Tue, 09 Jul 2024 20:46:19 +0000
Message-ID: <325731.rc1671217986@nixpkgs.nixlore.dev>
In-Reply-To: <325731.patch.5bdcce69a625@nixpkgs.nixlore.dev>
References: <325731@nixpkgs.nixlore.dev> <325731.patch.5bdcce69a625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325731#discussion_r1671217986
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/gis/qgis/unwrapped-ltr.nix b/pkgs/applications/gis/qgis/unwrapped-ltr.nix
> @@ -29,7 +29,7 @@
>  , postgresql
>  , proj
>  , protobuf
> -, python3
> +, python311

I am not really sure if we need to pin python in QGIS. [QGIS is building successfully](https://hydra.nixos.org/job/nixpkgs/trunk/qgis.x86_64-linux/all) even without this PR on Hydra.
