From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ffmpeg: some clean-up
Date: Sat, 20 Jan 2024 18:56:27 +0000
Message-ID: <282338.rc1460610318@nixpkgs.nixlore.dev>
In-Reply-To: <282338.rc1460549139@nixpkgs.nixlore.dev>
References: <282338@nixpkgs.nixlore.dev> <282338.rc1460549139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282338#discussion_r1460610318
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

I did not do that because in a later pr I'm planning to add more to that list and this also makes it easier to sort
