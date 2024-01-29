From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ffmpeg: some clean-up
Date: Mon, 29 Jan 2024 10:59:32 +0000
Message-ID: <282338.rc1469423790@nixpkgs.nixlore.dev>
In-Reply-To: <282338.rc1460549139@nixpkgs.nixlore.dev>
References: <282338@nixpkgs.nixlore.dev> <282338.rc1460549139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282338#discussion_r1469423790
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

That's not a huge issue IMHO. All new changes to this will be incremental. The intuitive thing to do here is to add new flags in the alphabetically correct place. I'll have an eye on that in reviews anyhow.
