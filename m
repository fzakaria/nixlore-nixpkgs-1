From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nv-codec-headers-12: 12.0.16.0 -> 12.1.14.0; ffmpeg: 6.0 -> 6.1; jellyfin-ffmpeg: 6.0-7 -> 6.0.1-1
Date: Wed, 29 Nov 2023 13:28:01 +0000
Message-ID: <270429.rc1409282122@nixpkgs.nixlore.dev>
In-Reply-To: <270429.patch.628c6e0be7e2@nixpkgs.nixlore.dev>
References: <270429@nixpkgs.nixlore.dev> <270429.patch.628c6e0be7e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270429#discussion_r1409282122
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
> @@ -470,6 +468,7 @@ stdenv.mkDerivation (finalAttrs: {
>      (enableFeature withMysofa "libmysofa")
>      (enableFeature withOpus "libopus")
>      (optionalString (versionAtLeast version "5.0" && withLibplacebo) "--enable-libplacebo")
> +    (optionalString (versionAtLeast version "6.1" && withLibaribcaption) "--enable-libaribcaption")

I'd prefer using optionals here but I'll probably just clean this up myself.
