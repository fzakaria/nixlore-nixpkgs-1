From: "Garklein" <Garklein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/exwm: add option to specify Emacs package
Date: Sun, 20 Apr 2025 10:37:28 +0000
Message-ID: <399840.rc2051691950@nixpkgs.nixlore.dev>
In-Reply-To: <399840.rc2051663310@nixpkgs.nixlore.dev>
References: <399840@nixpkgs.nixlore.dev> <399840.rc2051663310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399840#discussion_r2051691950
X-GitHub-Login: Garklein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/window-managers/exwm.nix b/nixos/modules/services/x11/window-managers/exwm.nix
> @@ -38,6 +38,13 @@ in
> [...]
>        };
> +      package = mkOption {
> +        type = types.package;
> +        default = pkgs.emacs;
> +        defaultText = literalExpression "pkgs.emacs";
> +        description = "Which Emacs package to use for EXWM.";
> +        example = literalExpression "pkgs.emacs-gtk";
> +      };

Thank you for telling me about that! I've changed it.
