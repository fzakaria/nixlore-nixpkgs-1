From: "LoCrealloc" <LoCrealloc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/prometheus/alertmanager-ntfy: init module
Date: Tue, 29 Apr 2025 07:48:25 +0000
Message-ID: <402291.rc2065721820@nixpkgs.nixlore.dev>
In-Reply-To: <402291.patch.25977534c0cf@nixpkgs.nixlore.dev>
References: <402291@nixpkgs.nixlore.dev> <402291.patch.25977534c0cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402291#discussion_r2065721820
X-GitHub-Login: LoCrealloc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/alertmanager-ntfy.nix b/nixos/modules/services/monitoring/prometheus/alertmanager-ntfy.nix
> @@ -0,0 +1,201 @@
> [...]
> +
> +    extraConfigFiles = lib.mkOption {
> +      type = lib.types.listOf lib.types.path;
> +      default = [ ];
> +      example = [ "/run/secrets/alertmanager-ntfy.yml" ];
> +      description = ''
> +        Config files to merge into the settings defined in [](#opt-services.prometheus.alertmanager-ntfy.settings).
> +        This is useful to avoid putting secrets into the nix store.

```suggestion
        This is useful to avoid putting secrets into the Nix store.
```
