From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ffmpeg: some clean-up
Date: Fri, 02 Feb 2024 09:17:13 +0000
Message-ID: <282338.rc1475776586@nixpkgs.nixlore.dev>
In-Reply-To: <282338.rc1460549139@nixpkgs.nixlore.dev>
References: <282338@nixpkgs.nixlore.dev> <282338.rc1460549139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282338#discussion_r1475776586
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
> @@ -534,6 +531,12 @@ stdenv.mkDerivation (finalAttrs: {
>      (enableFeature withZimg "libzimg")
>      (enableFeature withZlib "zlib")
>      (enableFeature withZmq "libzmq")
> +  # Sort into the options above if version is the oldest supported version

done
