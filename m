From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ffmpeg: some clean-up
Date: Sat, 20 Jan 2024 17:04:01 +0000
Message-ID: <282338.rc1460550488@nixpkgs.nixlore.dev>
In-Reply-To: <282338.rc1460542440@nixpkgs.nixlore.dev>
References: <282338@nixpkgs.nixlore.dev> <282338.rc1460542440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282338#discussion_r1460550488
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
> @@ -497,6 +496,7 @@ stdenv.mkDerivation (finalAttrs: {
>      (enableFeature withOpenjpeg "libopenjpeg")
>      (enableFeature withOpenmpt "libopenmpt")
>      (enableFeature withOpus "libopus")
> +    (optionalString (versionAtLeast version "5.0" && withPlacebo) "--enable-libplacebo")

I see this is done in a later commit.
