From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg: add metal support
Date: Fri, 07 Jun 2024 17:37:28 +0000
Message-ID: <316997.rc1631513320@nixpkgs.nixlore.dev>
In-Reply-To: <316997.rc1629952941@nixpkgs.nixlore.dev>
References: <316997@nixpkgs.nixlore.dev> <316997.rc1629952941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316997#discussion_r1631513320
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
> @@ -605,6 +607,7 @@ stdenv.mkDerivation (finalAttrs: {
>    ] ++ [
>      (enableFeature withLadspa "ladspa")
>      (enableFeature withLzma "lzma")
> +    (enableFeature withMetal "metal")

enclosed it with optionals
