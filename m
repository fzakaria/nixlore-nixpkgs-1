From: "nyukuru" <nyukuru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/waybar: add settings option
Date: Thu, 01 Oct 2026 21:06:31 +0000
Message-ID: <395687.rc4160483881@nixpkgs.nixlore.dev>
In-Reply-To: <395687.rc4159634178@nixpkgs.nixlore.dev>
References: <395687@nixpkgs.nixlore.dev> <395687.rc4159634178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395687#discussion_r4160483881
X-GitHub-Login: nyukuru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/wayland/waybar.nix b/nixos/modules/programs/wayland/waybar.nix
> @@ -6,27 +6,58 @@
> [...]
> -    package =
> -      lib.mkPackageOption pkgs "waybar" { }
> -      // lib.mkOption {
> -        apply = pkg: pkg.override { systemdSupport = true; };
> -      };
> +    package = lib.mkPackageOption pkgs "waybar" { } // {
> +      apply = pkg: pkg.override { systemdSupport = true; };
> +    };

It was from a linter
