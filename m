From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] airtame: init at 4.12.0
Date: Fri, 28 Feb 2025 06:29:57 +0000
Message-ID: <385723.rc1974875840@nixpkgs.nixlore.dev>
In-Reply-To: <385723.patch.e0eaefa7f609@nixpkgs.nixlore.dev>
References: <385723@nixpkgs.nixlore.dev> <385723.patch.e0eaefa7f609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385723#discussion_r1974875840
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ai/airtame/package.nix b/pkgs/by-name/ai/airtame/package.nix
> @@ -0,0 +1,136 @@
> [...]
> +  xorg,
> +  lib,
> +  libnotify,
> +  libappindicator-gtk3,
> +  systemd,
> +  pciutils,
> +}:
> +let

Please don't reuse pname.

While it is nice for DRY , it creates a binding that goes too far.

See further information about this here: https://github.com/nix-community/nixpkgs-lint/issues/21
