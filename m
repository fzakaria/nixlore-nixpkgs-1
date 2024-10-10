From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Flatpak: NixOS-integrated Flatpak package management
Date: Thu, 10 Oct 2024 14:21:34 +0000
Message-ID: <347605.rc1795549309@nixpkgs.nixlore.dev>
In-Reply-To: <347605.patch.6f3177c98c29@nixpkgs.nixlore.dev>
References: <347605@nixpkgs.nixlore.dev> <347605.patch.6f3177c98c29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347605#discussion_r1795549309
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/flatpak.md b/nixos/modules/services/desktops/flatpak.md
> @@ -25,7 +23,36 @@ in other cases, you will need to add something like the following to your
> [...]
> +- Control whether automatic updates are performed for Flatpak packages
> +
> +Important notes:
> +- Package versions are managed by Flatpak's servers, not nixpkgs.
> +- The `removeUnmanagedPackages` option defaults to `false`.
> +- The `automaticUpdates` option defaults to `false`. When set to `true`, it allows automatic updates of installed Flatpak packages.
> +
> +Be aware that updates to Flatpak packages may occur independently of your NixOS system updates. If you encounter issues with a Flatpak package, it's recommended to check with the upstream project first before reporting issues to NixOS.

That advise is generally not true. If the issue is related to the programs code then people should go upstream but it could also be that someone is missing a portal or something
