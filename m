From: "hbjydev" <hbjydev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] grafana-alloy: add NixOS module
Date: Mon, 10 Jun 2024 09:17:46 +0000
Message-ID: <318306.rc1632916560@nixpkgs.nixlore.dev>
In-Reply-To: <318306.r2107222850@nixpkgs.nixlore.dev>
References: <318306@nixpkgs.nixlore.dev> <318306.r2107222850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318306#discussion_r1632916560
X-GitHub-Login: hbjydev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/grafana-alloy.nix b/nixos/modules/services/monitoring/grafana-alloy.nix
> @@ -0,0 +1,80 @@
> [...]
> +        configuration file via `environment.etc."alloy/config.alloy"`.
> +
> +        This allows config reload, contrary to specifying a store path.
> +        A `reloadTrigger` for `config.alloy` is configured.
> +
> +        Other `*.alloy` files in the same directory (ignoring subdirs) are also
> +        honored, but it's necessary to manually extend
> +        `systemd.services.grafana-alloy.reloadTriggers to enable config reload

```suggestion
        `systemd.services.grafana-alloy.reloadTriggers` to enable config reload
```
