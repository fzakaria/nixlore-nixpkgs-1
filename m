From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/hysteria: init
Date: Wed, 04 Mar 2026 01:06:58 +0000
Message-ID: <307601.rc2881271725@nixpkgs.nixlore.dev>
In-Reply-To: <307601.patch.81568e78ed84@nixpkgs.nixlore.dev>
References: <307601@nixpkgs.nixlore.dev> <307601.patch.81568e78ed84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307601#discussion_r2881271725
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/hysteria.nix b/nixos/modules/services/networking/hysteria.nix
> @@ -0,0 +1,96 @@
> [...]
> +        containing the attribute `_secret` - a string pointing to a file
> +        containing the value the option should be set to.
> +      '';
> +    };
> +  };
> +  config = lib.mkIf cfg.enable {
> +    systemd.services.hysteria = {
> +      description = "Hysteria daemon, a powerful, lightning fast and censorship resistant proxy.";

Nitpick:

```suggestion
      description = "Hysteria daemon, a powerful, lightning fast and censorship resistant proxy";
```
