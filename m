From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alsa-plugins: add libsamplerate and ffmpeg plugins
Date: Mon, 15 Jul 2024 14:50:21 +0000
Message-ID: <288916.rc1677960179@nixpkgs.nixlore.dev>
In-Reply-To: <288916.patch.4dc89ac5b8c2@nixpkgs.nixlore.dev>
References: <288916@nixpkgs.nixlore.dev> <288916.patch.4dc89ac5b8c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288916#discussion_r1677960179
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/alsa-plugins/package.nix b/pkgs/by-name/al/alsa-plugins/package.nix
> @@ -13,7 +23,7 @@ stdenv.mkDerivation rec {
>  
>    # ToDo: a52, etc.?
>    buildInputs =
> -    [ alsa-lib libogg ]
> +    [ alsa-lib libogg libsamplerate ffmpeg.dev ]
>      ++ lib.optional (libpulseaudio != null) libpulseaudio
>      ++ lib.optional (libjack2 != null) libjack2;

Either we drop the optional here or make it proper options.
