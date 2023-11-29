From: "arthsmn" <arthsmn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nv-codec-headers-12: 12.0.16.0 -> 12.1.14.0; ffmpeg: 6.0 -> 6.1; jellyfin-ffmpeg: 6.0-7 -> 6.0.1-1
Date: Wed, 29 Nov 2023 18:25:28 +0000
Message-ID: <270429.rc1409704331@nixpkgs.nixlore.dev>
In-Reply-To: <270429.rc1409686080@nixpkgs.nixlore.dev>
References: <270429@nixpkgs.nixlore.dev> <270429.rc1409686080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270429#discussion_r1409704331
X-GitHub-Login: arthsmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
> @@ -441,6 +439,7 @@ stdenv.mkDerivation (finalAttrs: {
>       *  External libraries
>       */
>      (enableFeature withAlsa "alsa")
> +    (enableFeature withAribcaption "libaribcaption")

But withAribcaption checks for version at least 6.1, I think it is not a problem.
