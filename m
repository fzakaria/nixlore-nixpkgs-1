From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] niri: 0.1.10 -> 0.1.10.1
Date: Thu, 14 Nov 2024 11:37:50 +0000
Message-ID: <355868.rc1842074009@nixpkgs.nixlore.dev>
In-Reply-To: <355868.rc1842040029@nixpkgs.nixlore.dev>
References: <355868@nixpkgs.nixlore.dev> <355868.rc1842040029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355868#discussion_r1842074009
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/niri/package.nix b/pkgs/by-name/ni/niri/package.nix
> @@ -52,8 +43,8 @@ rustPlatform.buildRustPackage rec {
>    cargoLock = {
>      lockFile = ./Cargo.lock;
>      outputHashes = {
> -      "smithay-0.3.0" = "sha256-nSM7LukWHO2n2eWz5ipFNkTCYDvx/VvPXnKVngJFU0U=";
>        "libspa-0.8.0" = "sha256-kp5x5QhmgEqCrt7xDRfMFGoTK5IXOuvW2yOW02B8Ftk=";
> +      "smithay-0.3.0" = "sha256-nSM7LukWHO2n2eWz5ipFNkTCYDvx/VvPXnKVngJFU0U=";

I think it's best not to open the door for discussions about which dependency is more important than another one, and just use the update script which sorts them in a stable way.
