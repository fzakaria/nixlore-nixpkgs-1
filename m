From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ffmpeg: make version a regular parameter and use callPackage pattern
Date: Wed, 13 Mar 2024 19:41:26 +0000
Message-ID: <295691.rc1523826231@nixpkgs.nixlore.dev>
In-Reply-To: <295691.patch.ec34e3d7407c@nixpkgs.nixlore.dev>
References: <295691@nixpkgs.nixlore.dev> <295691.patch.ec34e3d7407c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295691#discussion_r1523826231
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ffmpeg/default.nix b/pkgs/development/libraries/ffmpeg/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +          CoreServices
> +          CoreAudio
> +          CoreMedia
> +          AVFoundation
> +          MediaToolbox
> +          VideoDecodeAcceleration
> +          VideoToolbox
> +          ;

This can be moved to the generic file.

Like I did in 44d160de6c642159d5c9d73795cdce872fca253b from #292498
