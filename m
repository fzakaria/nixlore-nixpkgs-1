From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [23.11] sngrep: add patch for CVE-2024-3119 & CVE-2024-3120
Date: Sat, 27 Apr 2024 13:23:22 +0000
Message-ID: <307212.rc1581830306@nixpkgs.nixlore.dev>
In-Reply-To: <307212.patch.0f352261f45b@nixpkgs.nixlore.dev>
References: <307212@nixpkgs.nixlore.dev> <307212.patch.0f352261f45b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307212#discussion_r1581830306
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/sniffers/sngrep/default.nix b/pkgs/applications/networking/sniffers/sngrep/default.nix
> @@ -27,6 +27,7 @@ stdenv.mkDerivation rec {
>        url = "https://github.com/irontec/sngrep/commit/ad1daf15c8387bfbb48097c25197bf330d2d98fc.patch";
>        hash = "sha256-g8fxvxi3d7jmZEKTbxqw29hJbm/ShsKKxstsOUGxTug=";
>      })
> +    ./1.7.0-CVE-2024-3119-CVE-2024-3120.patch

Forgot to `git add`? :)
