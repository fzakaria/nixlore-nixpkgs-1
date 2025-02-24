From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zigbee2mqtt_2: init at 2.1.1
Date: Mon, 24 Feb 2025 10:12:07 +0000
Message-ID: <371053.rc1967342939@nixpkgs.nixlore.dev>
In-Reply-To: <371053.patch.99eabc0ab3da@nixpkgs.nixlore.dev>
References: <371053@nixpkgs.nixlore.dev> <371053.patch.99eabc0ab3da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371053#discussion_r1967342939
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zi/zigbee2mqtt_1/package.nix b/pkgs/by-name/zi/zigbee2mqtt_1/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +  fetchFromGitHub,
> +  systemdMinimal,
> +  nixosTests,
> +  nix-update-script,
> +  withSystemd ? lib.meta.availableOn stdenv.hostPlatform systemdMinimal,
> +}:
> +
> +buildNpmPackage rec {

I would rather not have the `rec` but not important xD
