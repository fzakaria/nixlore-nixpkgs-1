From: "shelvacu" <shelvacu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add keyboardio keyboard support
Date: Sat, 27 Dec 2025 23:50:22 +0000
Message-ID: <344905.rc2649385500@nixpkgs.nixlore.dev>
In-Reply-To: <344905.patch.0dd70b8b6e72@nixpkgs.nixlore.dev>
References: <344905@nixpkgs.nixlore.dev> <344905.patch.0dd70b8b6e72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344905#discussion_r2649385500
X-GitHub-Login: shelvacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/keyboard/keyboardio.nix b/nixos/modules/hardware/keyboard/keyboardio.nix
> @@ -0,0 +1,24 @@
> [...]
> +      udev rules for keyboards from Keyboardio like the Model 100 or the Atreus.
> +      You need it when you want to flash a new configuration on the keyboard
> +      or use their live training in the browser.
> +      You may want to install the chrysalis package.
> +    '';
> +  };
> +
> +  config = mkIf cfg.enable { services.udev.packages = [ pkgs.keyboardio-udev-rules ]; };

add yourself as a maintainer of this module as well
