From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdal: 3.9.2 -> 3.9.3
Date: Thu, 17 Oct 2024 20:56:40 +0000
Message-ID: <349250.rc1805424204@nixpkgs.nixlore.dev>
In-Reply-To: <349250.patch.87bceb3a4d1c@nixpkgs.nixlore.dev>
References: <349250@nixpkgs.nixlore.dev> <349250.patch.87bceb3a4d1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349250#discussion_r1805424204
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gdal/default.nix b/pkgs/development/libraries/gdal/default.nix
> @@ -271,6 +267,9 @@ stdenv.mkDerivation (finalAttrs: {
>      # flakey tests, to remove on next release

Can these be removed?
