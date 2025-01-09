From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-lovelace-modules.frigate-hass-card: init at 6.1.2
Date: Thu, 09 Jan 2025 00:50:42 +0000
Message-ID: <371860.rc1908047005@nixpkgs.nixlore.dev>
In-Reply-To: <371860.patch.1c59dca4a0e0@nixpkgs.nixlore.dev>
References: <371860@nixpkgs.nixlore.dev> <371860.patch.1c59dca4a0e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371860#discussion_r1908047005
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

Please build the module from source. There are a few examples that use yarn among the other lovelace modules.
