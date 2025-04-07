From: "mguentner" <mguentner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librespot: add withMDNS + withDNS-SD arguments
Date: Mon, 07 Apr 2025 20:55:41 +0000
Message-ID: <396637.rc2031996646@nixpkgs.nixlore.dev>
In-Reply-To: <396637.rc2031698440@nixpkgs.nixlore.dev>
References: <396637@nixpkgs.nixlore.dev> <396637.rc2031698440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396637#discussion_r2031996646
X-GitHub-Login: mguentner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/librespot/default.nix b/pkgs/applications/audio/librespot/default.nix
> @@ -51,6 +52,7 @@ rustPlatform.buildRustPackage rec {
>    buildNoDefaultFeatures = true;
>    buildFeatures =
>      lib.optional withRodio "rodio-backend"
> +    ++ lib.optional withRodio "with-libmdns"

:facepalm:
