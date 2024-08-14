From: "litchipi" <litchipi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ifm: init at 4.0.2
Date: Wed, 14 Aug 2024 06:59:39 +0000
Message-ID: <328205.rc1716404706@nixpkgs.nixlore.dev>
In-Reply-To: <328205.rc1715805980@nixpkgs.nixlore.dev>
References: <328205@nixpkgs.nixlore.dev> <328205.rc1715805980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328205#discussion_r1716404706
X-GitHub-Login: litchipi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/ifm.nix b/nixos/modules/services/web-apps/ifm.nix
> @@ -0,0 +1,81 @@
> [...]
> +let
> +  cfg = config.services.ifm;
> +
> +  version = "4.0.2";
> +  src = pkgs.fetchurl {
> +    url = "https://github.com/misterunknown/ifm/releases/download/v${version}/cdn.ifm.php";
> +    hash = "sha256-37WbRM6D7JGmd//06zMhxMGIh8ioY8vRUmxX4OHgqBE=";
> +  };

Working on it, sorry didn't thought of these problems.

However, the name `ifm` is already taken as a package name (in `pkgs/tools/graphics/ifm`), so I don't really know what to name it...
