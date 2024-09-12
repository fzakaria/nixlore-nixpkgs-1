From: "benjamb" <benjamb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] upower: Upgrade to 1.90.6 and extend CriticalPowerActions
Date: Thu, 12 Sep 2024 11:18:46 +0000
Message-ID: <341086.rc1756659136@nixpkgs.nixlore.dev>
In-Reply-To: <341086.rc1752805795@nixpkgs.nixlore.dev>
References: <341086@nixpkgs.nixlore.dev> <341086.rc1752805795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341086#discussion_r1756659136
X-GitHub-Login: benjamb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/upower/default.nix b/pkgs/os-specific/linux/upower/default.nix
> @@ -80,6 +81,7 @@ stdenv.mkDerivation (finalAttrs: {
>    buildInputs = [
>      libgudev
>      libusb1
> +    polkit

Indeed, it doesn't look like it's used.
