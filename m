From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/installer: enable networkmanager by default
Date: Sun, 29 Jun 2025 07:55:10 +0000
Message-ID: <420923.rc2173637543@nixpkgs.nixlore.dev>
In-Reply-To: <420923.patch.b05541933def@nixpkgs.nixlore.dev>
References: <420923@nixpkgs.nixlore.dev> <420923.patch.b05541933def@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420923#discussion_r2173637543
X-GitHub-Login: K900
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

I don't like this comment now. Should we just say "use `nmcli` for network management" or something? Who cares what other distros do if that's our default now?
