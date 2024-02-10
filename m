From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] xppen: init package with nixos module
Date: Sat, 10 Feb 2024 11:44:29 +0000
Message-ID: <285660.rc1485071338@nixpkgs.nixlore.dev>
In-Reply-To: <285660.rc1483763294@nixpkgs.nixlore.dev>
References: <285660@nixpkgs.nixlore.dev> <285660.rc1483763294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285660#discussion_r1485071338
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/xppen.nix b/nixos/modules/programs/xppen.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +    environment.systemPackages = [
> +      cfg.package
> +    ];
> +
> +    services.udev.packages = [ cfg.package ];
> +
> +    system.activationScripts.xppen.text = with pkgs; ''

Great idea thanks
