From: "yeoldegrove" <yeoldegrove@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kleiner-brauhelfer-2: init at 2.6.2-unstable-2024-12-08
Date: Mon, 24 Mar 2025 07:06:44 +0000
Message-ID: <392432.rc2009569255@nixpkgs.nixlore.dev>
In-Reply-To: <392432.rc2009355881@nixpkgs.nixlore.dev>
References: <392432@nixpkgs.nixlore.dev> <392432.rc2009355881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392432#discussion_r2009569255
X-GitHub-Login: yeoldegrove
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kl/kleiner-brauhelfer-2/package.nix b/pkgs/by-name/kl/kleiner-brauhelfer-2/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +  qt6,
> +  makeDesktopItem,
> +  copyDesktopItems,
> +}:
> +
> +let
> +  inherit (qt6)
> +    qtbase

I now also inherit qmake and reference it without qt6.
