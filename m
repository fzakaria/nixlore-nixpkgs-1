From: "league" <league@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clips: 6.4.1 -> 6.40
Date: Mon, 17 Jun 2024 14:46:00 +0000
Message-ID: <320509.rc1642937377@nixpkgs.nixlore.dev>
In-Reply-To: <320509.patch.222f6e376b43@nixpkgs.nixlore.dev>
References: <320509@nixpkgs.nixlore.dev> <320509.patch.222f6e376b43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320509#discussion_r1642937377
X-GitHub-Login: league
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/clips/default.nix b/pkgs/development/interpreters/clips/default.nix
> @@ -1,14 +1,14 @@
>  { lib, stdenv, fetchurl }:
>  
>  stdenv.mkDerivation rec {
> -  version = "6.4.1";
> +  version = "6.40";

This is actually a downgrade. Version 6.4.1 was released in 2023-04. Version 6.40 was released in 2021-06.
https://sourceforge.net/projects/clipsrules/files/CLIPS/
I have reported that to repology, but I'm not sure if that will (eventually) solve the problem for nixpkgs auto-update bot.
