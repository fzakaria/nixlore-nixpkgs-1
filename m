From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ant: 1.10.11 -> 1.10.15, add update script
Date: Sun, 03 Nov 2024 20:07:18 +0000
Message-ID: <353301.rc1827056545@nixpkgs.nixlore.dev>
In-Reply-To: <353301.rc1826984513@nixpkgs.nixlore.dev>
References: <353301@nixpkgs.nixlore.dev> <353301.rc1826984513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353301#discussion_r1827056545
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/apache-ant/default.nix b/pkgs/development/tools/build-managers/apache-ant/default.nix
> @@ -78,6 +78,10 @@ stdenv.mkDerivation rec {
>        chmod +x $out/bin/ant
>      ''; # */
>  
> +  passthru = {
> +    updateScript = ./update.sh;

Indeed; I forgot about `gitUpdater` :sweat_smile: Used in latest push.
