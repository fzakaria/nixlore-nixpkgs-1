From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-lovelace-modules.frigate-hass-card: init at 6.1.2
Date: Sat, 11 Jan 2025 16:59:28 +0000
Message-ID: <371860.rc1912095643@nixpkgs.nixlore.dev>
In-Reply-To: <371860.rc1908047005@nixpkgs.nixlore.dev>
References: <371860@nixpkgs.nixlore.dev> <371860.rc1908047005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371860#discussion_r1912095643
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/frigate-hass-card/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/frigate-hass-card/package.nix
> @@ -0,0 +1,33 @@
> +{
> +  lib,
> +  stdenv,
> +  fetchzip,
> +}:
> +stdenv.mkDerivation rec {

Meh, in that case, please add a TODO to migrate to the source build once we have support for the yarn berry lockfile format.
