From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-studio: override libcef with obs build
Date: Sun, 07 Jul 2024 14:00:15 +0000
Message-ID: <317589.rc1667700646@nixpkgs.nixlore.dev>
In-Reply-To: <317589.rc1666613006@nixpkgs.nixlore.dev>
References: <317589@nixpkgs.nixlore.dev> <317589.rc1666613006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317589#discussion_r1667700646
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/default.nix b/pkgs/applications/video/obs-studio/default.nix
> @@ -198,9 +214,18 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +      eclairevoyant
> +      jb55
> +      materus
> +      fpletz
> +    ];
>      license = with licenses; [ gpl2Plus ] ++ optional withFdk fraunhofer-fdk;
> -    platforms = [ "x86_64-linux" "i686-linux" "aarch64-linux" ];
> +    platforms = [

Marking this a draft for now. I was searching for binaries for other architectures but wasn't successful. It would be best if our version of CEF would be supported but I'm not sure what's the problem. Using the binary provided by OBS does fix it though.
