From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pam: kwallet: add the `forceRun` option
Date: Wed, 31 Jul 2024 14:43:44 +0000
Message-ID: <331278.rc1698644637@nixpkgs.nixlore.dev>
In-Reply-To: <331278.rc1698572081@nixpkgs.nixlore.dev>
References: <331278@nixpkgs.nixlore.dev> <331278.rc1698572081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331278#discussion_r1698644637
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -489,6 +489,20 @@ let
> [...]
> +            For many Wayland-based window managers (Sway, Hyprland, etc),
> +            logging in from a TTY is the only officially supported method
> +            (even though logging in from a Display Manger should work). If you
> +            intend to log-in from a TTY, it is recommended that you enable
> +            this option **and** ensure that `plasma-kwallet-pam.service` is
> +            triggered by `graphical-session.target`.
> +          '';
> +        };

missed that, sorry, force pushed again
