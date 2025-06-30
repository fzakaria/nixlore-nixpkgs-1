From: "Svenum" <Svenum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fanctrl: init at 1.0.3; add nixos module
Date: Mon, 30 Jun 2025 07:03:11 +0000
Message-ID: <388514.rc2174369093@nixpkgs.nixlore.dev>
In-Reply-To: <388514.rc2172116291@nixpkgs.nixlore.dev>
References: <388514@nixpkgs.nixlore.dev> <388514.rc2172116291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388514#discussion_r2174369093
X-GitHub-Login: Svenum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/fw-fanctrl.nix b/nixos/modules/hardware/fw-fanctrl.nix
> @@ -0,0 +1,132 @@
> [...]
> +    };
> +
> +    config = lib.mkOption {
> +      default = { };
> +      description = ''
> +        Additional config entries for the fw-fanctrl service (documentation: https://github.com/TamtamHero/fw-fanctrl/blob/main/doc/configuration.md)
> +      '';
> +      type = lib.types.submodule {

I didn't know that this way does exists. I implemented it!

Do you maybe know where a doc for the "freeformType" option is, that I could read a bit more about it?
