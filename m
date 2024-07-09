From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] grass: pin to python 3.11
Date: Tue, 09 Jul 2024 20:46:45 +0000
Message-ID: <325731.rc1671218413@nixpkgs.nixlore.dev>
In-Reply-To: <325731.patch.bf6402fcc365@nixpkgs.nixlore.dev>
References: <325731@nixpkgs.nixlore.dev> <325731.patch.bf6402fcc365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325731#discussion_r1671218413
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/gis/qgis/unwrapped.nix b/pkgs/applications/gis/qgis/unwrapped.nix
> @@ -29,7 +29,7 @@
>  , postgresql
>  , proj
>  , protobuf
> -, python3

Not sure about pinning here either.
