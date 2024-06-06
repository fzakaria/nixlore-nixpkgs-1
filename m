From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg: add metal support
Date: Thu, 06 Jun 2024 17:28:21 +0000
Message-ID: <316997.rc1629952941@nixpkgs.nixlore.dev>
In-Reply-To: <316997.patch.b1e72e80825e@nixpkgs.nixlore.dev>
References: <316997@nixpkgs.nixlore.dev> <316997.patch.b1e72e80825e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316997#discussion_r1629952941
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
> @@ -605,6 +607,7 @@ stdenv.mkDerivation (finalAttrs: {
>    ] ++ [
>      (enableFeature withLadspa "ladspa")
>      (enableFeature withLzma "lzma")
> +    (enableFeature withMetal "metal")

Older ffmpeg doesn't know about this flag.
