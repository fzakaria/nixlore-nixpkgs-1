From: "FZDSLR" <FZDSLR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/8]_webrtc-audio-processing:_0.3_=E2=86=92_2.1?=
Date: Thu, 08 May 2025 15:51:31 +0000
Message-ID: <402787.rc2080000445@nixpkgs.nixlore.dev>
In-Reply-To: <402787.rc2079912955@nixpkgs.nixlore.dev>
References: <402787@nixpkgs.nixlore.dev> <402787.rc2079912955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402787#discussion_r2080000445
X-GitHub-Login: FZDSLR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pipewire/default.nix b/pkgs/development/libraries/pipewire/default.nix
> @@ -72,7 +72,7 @@
>  let
>    webrtc-audio-processings = lib.filter (lib.meta.availableOn stdenv.hostPlatform) [
>      webrtc-audio-processing_1
> -    webrtc-audio-processing

Yes. We can just add v2 to the available list or force pipewire to use v2.
