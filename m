From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] monkeysAudio: 10.76 -> 10.81
Date: Sat, 30 Nov 2024 17:59:09 +0000
Message-ID: <360264.rc1864404185@nixpkgs.nixlore.dev>
In-Reply-To: <360264.patch.71ec67dcc77b@nixpkgs.nixlore.dev>
References: <360264@nixpkgs.nixlore.dev> <360264.patch.71ec67dcc77b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360264#discussion_r1864404185
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mac/package.nix b/pkgs/by-name/ma/mac/package.nix
> @@ -1,36 +0,0 @@
> [...]
> -stdenv.mkDerivation rec {
> -  pname = "mac";
> -  version = "4.11-u4-b5-s7";
> -
> -  src = fetchurl {
> -    url = "https://www.deb-multimedia.org/pool/main/m/monkeys-audio/monkeys-audio_${version}.orig.tar.gz";
> -    sha256 = "16i96cw5r3xbsivjigqp15vv32wa38k86mxq11qx1pzmpryqpqkk";
> -  };

Thanks for noticing this!
