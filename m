From: "mjoerg" <mjoerg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] grass: pin to python 3.11
Date: Tue, 09 Jul 2024 21:01:12 +0000
Message-ID: <325731.rc1671235117@nixpkgs.nixlore.dev>
In-Reply-To: <325731.rc1671217986@nixpkgs.nixlore.dev>
References: <325731@nixpkgs.nixlore.dev> <325731.rc1671217986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325731#discussion_r1671235117
X-GitHub-Login: mjoerg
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

I think those builds happened before the switch to Python 3.12 as the default version happened.
