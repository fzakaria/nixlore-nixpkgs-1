From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qgis: add server support
Date: Thu, 12 Sep 2024 08:00:06 +0000
Message-ID: <267301.rc1756342942@nixpkgs.nixlore.dev>
In-Reply-To: <267301.patch.9067c29c9a6f@nixpkgs.nixlore.dev>
References: <267301@nixpkgs.nixlore.dev> <267301.patch.9067c29c9a6f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267301#discussion_r1756342942
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/gis/qgis/default.nix b/pkgs/applications/gis/qgis/default.nix
> @@ -32,6 +32,14 @@ in symlinkJoin rec {
>      wrapProgram $out/bin/qgis \
>        --prefix PATH : $program_PATH \
>        --set PYTHONPATH $program_PYTHONPATH
> +
> +    wrapProgram $out/bin/qgis_mapserver \
> +      --prefix PATH : $program_PATH \
> +      --set PYTHONPATH $program_PYTHONPATH

Obsoleted by #339337.
