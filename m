From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] prometheus-mktxp-exporter NixOS module init + mktxp bump
Date: Sun, 16 Nov 2025 08:42:02 +0000
Message-ID: <422550.rc2531753908@nixpkgs.nixlore.dev>
In-Reply-To: <422550.patch.ae74d48e5ea2@nixpkgs.nixlore.dev>
References: <422550@nixpkgs.nixlore.dev> <422550.patch.ae74d48e5ea2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422550#discussion_r2531753908
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/mktxp.nix b/nixos/modules/services/monitoring/prometheus/exporters/mktxp.nix
> @@ -0,0 +1,586 @@
> [...]
> +      type = types.nullOr types.path;
> +      default = null;
> +      description = ''
> +        The path to the mktxp configuration ini file. For more info see
> +        https://github.com/akpw/mktxp
> +
> +        Note that setting this option is mutually exclusive with setting
> +        the `settings` option.

```suggestion
        <https://github.com/akpw/mktxp>

        Note that setting this option is mutually exclusive with setting
        the {option}`settings` option.
```
