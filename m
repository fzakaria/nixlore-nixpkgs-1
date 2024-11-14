From: "sodiboo" <sodiboo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] niri: 0.1.10 -> 0.1.10.1
Date: Thu, 14 Nov 2024 11:55:52 +0000
Message-ID: <355868.rc1842097437@nixpkgs.nixlore.dev>
In-Reply-To: <355868.rc1842040029@nixpkgs.nixlore.dev>
References: <355868@nixpkgs.nixlore.dev> <355868.rc1842040029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355868#discussion_r1842097437
X-GitHub-Login: sodiboo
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

yeah, wasn't looking to discuss this extensively (see: approved before I got any response), just felt out of place. update script outputting it is a perfectly valid justification; I just thought it was odd if this was *manually* reordered.
