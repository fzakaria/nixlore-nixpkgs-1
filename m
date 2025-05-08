From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/8]_webrtc-audio-processing:_0.3_=E2=86=92_2.1?=
Date: Thu, 08 May 2025 15:06:53 +0000
Message-ID: <402787.rc2079912955@nixpkgs.nixlore.dev>
In-Reply-To: <402787.patch.aecafce69966@nixpkgs.nixlore.dev>
References: <402787@nixpkgs.nixlore.dev> <402787.patch.aecafce69966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402787#discussion_r2079912955
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pipewire/default.nix b/pkgs/development/libraries/pipewire/default.nix
> @@ -72,7 +72,7 @@
>  let
>    webrtc-audio-processings = lib.filter (lib.meta.availableOn stdenv.hostPlatform) [
>      webrtc-audio-processing_1
> -    webrtc-audio-processing

pipewire 1.4.2 contains https://gitlab.freedesktop.org/pipewire/pipewire/-/commit/d186297745b9c4c234192cf18d670c9cab6b7fb7 so we should be able to use the newer version here, too, can't we?
