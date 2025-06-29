From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/installer: enable networkmanager by default
Date: Sun, 29 Jun 2025 13:37:09 +0000
Message-ID: <420923.rc2173762158@nixpkgs.nixlore.dev>
In-Reply-To: <420923.rc2173637543@nixpkgs.nixlore.dev>
References: <420923@nixpkgs.nixlore.dev> <420923.rc2173637543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420923#discussion_r2173762158
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/tools.nix b/nixos/modules/installer/tools/tools.nix
> @@ -110,7 +110,7 @@ let
>        # networking.hostName = "nixos"; # Define your hostname.
>        # Pick only one of the below networking options.
>        # networking.wireless.enable = true;  # Enables wireless support via wpa_supplicant.
> -      # networking.networkmanager.enable = true;  # Easiest to use and most distros use this by default.
> +      networking.networkmanager.enable = true;  # Easiest to use and the default on most distros.

Though, the funny thing is, if I wanted to configure WLAN networks declaratively I would likely use networkmanager as well.

Is `networking.wireless` still something we should mention?
