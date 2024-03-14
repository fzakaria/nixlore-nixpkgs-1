From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ffmpeg: make version a regular parameter and use callPackage pattern
Date: Thu, 14 Mar 2024 18:38:39 +0000
Message-ID: <295691.rc1525341146@nixpkgs.nixlore.dev>
In-Reply-To: <295691.rc1523826231@nixpkgs.nixlore.dev>
References: <295691@nixpkgs.nixlore.dev> <295691.rc1523826231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295691#discussion_r1525341146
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

Your explanation makes sense to me.
