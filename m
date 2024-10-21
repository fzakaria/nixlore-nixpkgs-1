From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdal: 3.9.2 -> 3.9.3
Date: Mon, 21 Oct 2024 11:26:38 +0000
Message-ID: <349250.rc1808603800@nixpkgs.nixlore.dev>
In-Reply-To: <349250.rc1805425997@nixpkgs.nixlore.dev>
References: <349250@nixpkgs.nixlore.dev> <349250.rc1805425997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349250#discussion_r1808603800
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gdal/default.nix b/pkgs/development/libraries/gdal/default.nix
> @@ -271,6 +267,9 @@ stdenv.mkDerivation (finalAttrs: {
>      # flakey tests, to remove on next release
>      "test_vsiaz_write_blockblob_chunk_size_1"
>      "test_vsiaz_fake_write"
> +    # failing for unknown reason
> +    # https://github.com/OSGeo/gdal/pull/10806#issuecomment-2362054085
> +    "test_ogr_gmlas_billion_laugh"

Not sure.
