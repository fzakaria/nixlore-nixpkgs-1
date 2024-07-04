From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/hysteria: init
Date: Thu, 04 Jul 2024 10:12:43 +0000
Message-ID: <307601.rc1665484410@nixpkgs.nixlore.dev>
In-Reply-To: <307601.patch.81568e78ed84@nixpkgs.nixlore.dev>
References: <307601@nixpkgs.nixlore.dev> <307601.patch.81568e78ed84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307601#discussion_r1665484410
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/hysteria.nix b/nixos/modules/services/networking/hysteria.nix
> @@ -0,0 +1,108 @@
> [...]
> +    assertions = [
> +      {
> +        assertion = cfg.configFile != null;
> +        message = "A configuration file is required for Hysteria";
> +      }
> +    ];
> +
> +    systemd.services."hysteria" = {

nit
```suggestion
    systemd.services.hysteria = {
```
