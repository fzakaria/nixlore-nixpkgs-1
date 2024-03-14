From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ffmpeg: make version a regular parameter and use callPackage pattern
Date: Thu, 14 Mar 2024 03:35:00 +0000
Message-ID: <295691.rc1524158823@nixpkgs.nixlore.dev>
In-Reply-To: <295691.rc1523826231@nixpkgs.nixlore.dev>
References: <295691@nixpkgs.nixlore.dev> <295691.rc1523826231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295691#discussion_r1524158823
X-GitHub-Login: Atemu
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

Your work there is also good but I kinda prefer this honestly.

Reason being that we get control over individual deps in the override interface and they're still defined within the package; best of both worlds.
