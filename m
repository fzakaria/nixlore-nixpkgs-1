From: "nealfennimore" <nealfennimore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-lovelace-modules.frigate-hass-card: init at 6.1.2
Date: Sat, 11 Jan 2025 16:22:14 +0000
Message-ID: <371860.rc1912082854@nixpkgs.nixlore.dev>
In-Reply-To: <371860.rc1908047005@nixpkgs.nixlore.dev>
References: <371860@nixpkgs.nixlore.dev> <371860.rc1908047005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371860#discussion_r1912082854
X-GitHub-Login: nealfennimore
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

The card is using yarn berry lock file, so I'm running into errors similar to those mentioned in https://github.com/NixOS/nixpkgs/issues/254369. I might just close this since there's no resolution for this issue yet and I'm hesitant to hack around it.

Could you also review https://github.com/NixOS/nixpkgs/pull/371866 when you get a chance @mweinelt?
