From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ffmpeg: some clean-up
Date: Sat, 20 Jan 2024 17:01:23 +0000
Message-ID: <282338.rc1460549139@nixpkgs.nixlore.dev>
In-Reply-To: <282338.patch.c819f1aef8af@nixpkgs.nixlore.dev>
References: <282338@nixpkgs.nixlore.dev> <282338.patch.c819f1aef8af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282338#discussion_r1460549139
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
> @@ -534,6 +531,12 @@ stdenv.mkDerivation (finalAttrs: {
>      (enableFeature withZimg "libzimg")
>      (enableFeature withZlib "zlib")
>      (enableFeature withZmq "libzmq")
> +  # Sort into the options above if version is the oldest supported version

Just put it into the correct position now.
