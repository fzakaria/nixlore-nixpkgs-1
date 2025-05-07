From: "FZDSLR" <FZDSLR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/8]_webrtc-audio-processing:_0.3_=E2=86=92_2.1?=
Date: Wed, 07 May 2025 00:50:19 +0000
Message-ID: <402787.rc2076593597@nixpkgs.nixlore.dev>
In-Reply-To: <402787.rc2076427982@nixpkgs.nixlore.dev>
References: <402787@nixpkgs.nixlore.dev> <402787.rc2076427982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402787#discussion_r2076593597
X-GitHub-Login: FZDSLR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/dino/default.nix b/pkgs/applications/networking/instant-messengers/dino/default.nix
> @@ -89,7 +89,7 @@ stdenv.mkDerivation (finalAttrs: {
>      gst-plugins-good # contains rtpbin, required for VP9
>      gst-plugins-bad # required for H264, MSDK
>      gst-vaapi # required for VAAPI
> -    webrtc-audio-processing
> +    webrtc-audio-processing_0_3

Thank you for your review. Dino in nixpkgs is now 0.4.5 so make this change may break the build. This change could be applied when we level up the dino package in nixpkgs to 0.5.0 or higher.
