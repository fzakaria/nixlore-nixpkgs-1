From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] free42: packaging fixes
Date: Mon, 03 Feb 2025 14:56:52 +0000
Message-ID: <377520.rc1939521600@nixpkgs.nixlore.dev>
In-Reply-To: <377520.patch.47c6ab8f4c19@nixpkgs.nixlore.dev>
References: <377520@nixpkgs.nixlore.dev> <377520.patch.47c6ab8f4c19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377520#discussion_r1939521600
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/free42/package.nix b/pkgs/by-name/fr/free42/package.nix
> @@ -27,7 +27,7 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    buildInputs = [
>      alsa-lib
> -    gtk3
> +    wrapGAppsHook3

wrapGAppsHook3 goes in nativeBuildInputs, I think
