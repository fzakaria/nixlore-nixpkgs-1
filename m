From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/8]_webrtc-audio-processing:_0.3_=E2=86=92_2.1?=
Date: Wed, 07 May 2025 09:55:25 +0000
Message-ID: <402787.rc2077270455@nixpkgs.nixlore.dev>
In-Reply-To: <402787.rc2076427982@nixpkgs.nixlore.dev>
References: <402787@nixpkgs.nixlore.dev> <402787.rc2076427982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402787#discussion_r2077270455
X-GitHub-Login: SuperSandro2000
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

We have the update to 0.5.0 already but due to dependency problems with libsoup it is still stuck in staging-next https://github.com/NixOS/nixpkgs/blob/staging-next/pkgs/applications/networking/instant-messengers/dino/default.nix#L40
