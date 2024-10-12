From: "zyhe16" <zyhe16@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Flatpak: NixOS-integrated Flatpak package management
Date: Sat, 12 Oct 2024 14:19:15 +0000
Message-ID: <347605.rc1797709375@nixpkgs.nixlore.dev>
In-Reply-To: <347605.rc1795538657@nixpkgs.nixlore.dev>
References: <347605@nixpkgs.nixlore.dev> <347605.rc1795538657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347605#discussion_r1797709375
X-GitHub-Login: zyhe16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/flatpak.nix b/nixos/modules/services/desktops/flatpak.nix
> @@ -43,6 +100,11 @@ in {
>        "/var/lib/flatpak/exports"
>      ];
>  
> +    system.activationScripts.flatpak-setup = ''

I still kept the activation script because they serve different purposes. The activation script is for installation and optional package updates during build and the systemd service is for automatic updates (in a specific time period in the updated code).
