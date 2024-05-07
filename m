From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tlpui: init at 1.6.5
Date: Tue, 07 May 2024 10:00:37 +0000
Message-ID: <305278.rc1592160508@nixpkgs.nixlore.dev>
In-Reply-To: <305278.patch.1fb4fe609fe5@nixpkgs.nixlore.dev>
References: <305278@nixpkgs.nixlore.dev> <305278.patch.1fb4fe609fe5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305278#discussion_r1592160508
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tl/tlpui/package.nix b/pkgs/by-name/tl/tlpui/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +  gtk3,
> +  lib,
> +  pciutils,
> +  python3Packages,
> +  substituteAll,
> +  tlp,
> +  usbutils,
> +  wrapGAppsHook,

It has been renamed to `wrapGAppsHook3` to avoid confusion.
