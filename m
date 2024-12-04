From: "gigamonster256" <gigamonster256@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ladybird: Update darwin sdk version
Date: Wed, 04 Dec 2024 00:08:57 +0000
Message-ID: <361319.rc1868522431@nixpkgs.nixlore.dev>
In-Reply-To: <361319.rc1868230601@nixpkgs.nixlore.dev>
References: <361319@nixpkgs.nixlore.dev> <361319.rc1868230601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361319#discussion_r1868522431
X-GitHub-Login: gigamonster256
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/ladybird/default.nix b/pkgs/applications/networking/browsers/ladybird/default.nix
> @@ -107,6 +105,7 @@ stdenv.mkDerivation (finalAttrs: {
>    buildInputs = with qt6Packages; [
>      curl
>      ffmpeg
> +    fontconfig

I don't know enough about how NixOS, fontconfig, and the fonts.fontDir.enable option interact to be able to say for sure, I just know that fontconfig is definitely a dependency for ladybird on macos as of https://github.com/LadybirdBrowser/ladybird/commit/dd1b8de671747f0a5efc84b77933e13208136507 and seems to have always been a dependency on linux.
