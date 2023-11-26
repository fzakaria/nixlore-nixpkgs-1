From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_osm2pgsql:_1.9.2_=E2=86=92_1.10.0?=
Date: Sun, 26 Nov 2023 19:45:28 +0000
Message-ID: <270173.rc1405466552@nixpkgs.nixlore.dev>
In-Reply-To: <270173.patch.8de993d04938@nixpkgs.nixlore.dev>
References: <270173@nixpkgs.nixlore.dev> <270173.patch.8de993d04938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270173#discussion_r1405466552
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/osm2pgsql/default.nix b/pkgs/tools/misc/osm2pgsql/default.nix
> @@ -46,6 +47,7 @@ stdenv.mkDerivation (finalAttrs: {
>      fmt
>      libosmium
>      nlohmann_json
> +    opencv

And `cimg` is not needed anymore:
> The biggest change is that we switch from using the CImg to the OpenCV library which makes the code an order of magnitude faster.
