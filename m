From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emulationstation: 2.0.1a -> 2.11.2
Date: Mon, 16 Oct 2023 09:35:04 +0000
Message-ID: <261276.rc1360390962@nixpkgs.nixlore.dev>
In-Reply-To: <261276.patch.5610ab2caef2@nixpkgs.nixlore.dev>
References: <261276@nixpkgs.nixlore.dev> <261276.patch.5610ab2caef2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261276#discussion_r1360390962
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/emulationstation/default.nix b/pkgs/applications/emulators/emulationstation/default.nix
> @@ -1,31 +1,21 @@
>  { lib, stdenv, fetchFromGitHub, pkg-config, cmake, curl, boost, eigen
> -, freeimage, freetype, libGLU, libGL, SDL2, alsa-lib, libarchive
> +, freeimage, freetype, libGLU, libGL, rapidjson, SDL2, alsa-lib, vlc
>  , fetchpatch }:

fetchpatch is unused
