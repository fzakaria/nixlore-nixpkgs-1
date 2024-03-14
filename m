From: "michaelgrahamevans" <michaelgrahamevans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fretboard: 5.3 -> 5.4
Date: Thu, 14 Mar 2024 12:09:59 +0000
Message-ID: <295614.rc1524730079@nixpkgs.nixlore.dev>
In-Reply-To: <295614.patch.95f5fbdbfdc3@nixpkgs.nixlore.dev>
References: <295614@nixpkgs.nixlore.dev> <295614.patch.95f5fbdbfdc3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295614#discussion_r1524730079
X-GitHub-Login: michaelgrahamevans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/fretboard/package.nix b/pkgs/by-name/fr/fretboard/package.nix
> @@ -48,15 +49,21 @@ stdenv.mkDerivation rec {
> [...]
>      description = "Look up guitar chords";
>      homepage = "https://github.com/bragefuglseth/fretboard";
>      changelog = "https://github.com/bragefuglseth/fretboard/releases/tag/v${version}";
>      license = licenses.gpl3Plus;
>      maintainers = with maintainers; [ michaelgrahamevans ];
>      mainProgram = "fretboard";
> -    platforms = platforms.linux;
> +    platforms = platforms.unix;

Nice, thanks for adding Darwin support. I cannot test it unfortunately.
