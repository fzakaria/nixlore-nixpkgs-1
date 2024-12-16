From: "kurnevsky" <kurnevsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vtk: add vtk-dicom module
Date: Mon, 16 Dec 2024 10:01:45 +0000
Message-ID: <317335.rc1886526200@nixpkgs.nixlore.dev>
In-Reply-To: <317335.rc1714012869@nixpkgs.nixlore.dev>
References: <317335@nixpkgs.nixlore.dev> <317335.rc1714012869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317335#discussion_r1886526200
X-GitHub-Login: kurnevsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/vtk/generic.nix b/pkgs/development/libraries/vtk/generic.nix
> @@ -23,6 +24,18 @@ in stdenv.mkDerivation {
>      sha256 = sourceSha256;
>    };
>  
> +  preConfigure = let

Moved to postPatch.
