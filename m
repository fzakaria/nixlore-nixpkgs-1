From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-lovelace-modules.frigate-hass-card: init at 6.1.2
Date: Fri, 17 Jan 2025 23:46:02 +0000
Message-ID: <371860.rc1920878744@nixpkgs.nixlore.dev>
In-Reply-To: <371860.patch.1c59dca4a0e0@nixpkgs.nixlore.dev>
References: <371860@nixpkgs.nixlore.dev> <371860.patch.1c59dca4a0e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371860#discussion_r1920878744
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/frigate-hass-card/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/frigate-hass-card/package.nix
> @@ -0,0 +1,34 @@
> +{
> +  lib,
> +  stdenv,
> +  fetchzip,
> +}:
> +stdenv.mkDerivation rec {
> +  pname = "frigate-hass-card";
> +  version = "6.1.2";

6.3.4 is the latest release
