From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdal: 3.9.2 -> 3.9.3
Date: Mon, 21 Oct 2024 11:24:45 +0000
Message-ID: <349250.rc1808601188@nixpkgs.nixlore.dev>
In-Reply-To: <349250.rc1805424204@nixpkgs.nixlore.dev>
References: <349250@nixpkgs.nixlore.dev> <349250.rc1805424204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349250#discussion_r1808601188
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gdal/default.nix b/pkgs/development/libraries/gdal/default.nix
> @@ -271,6 +267,9 @@ stdenv.mkDerivation (finalAttrs: {
>      # flakey tests, to remove on next release

`test_vsiaz_fake_write` was marked as flaky in https://github.com/OSGeo/gdal/commit/b21dcc52aaecd5edaf510ea70bfeb05d622648cf#diff-ff89ab96d4c6a2de306624bc0b7ad8dc66e0d4720e229fe58bf340751e55bc06R460 . 

`test_vsiaz_write_blockblob_chunk_size_1` doesn't look to be present in GDAL 3.9.3. 

Both can be dropped.
