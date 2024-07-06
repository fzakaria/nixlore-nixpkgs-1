From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/prometheus-snmp-exporter: add environmentFile option
Date: Sat, 06 Jul 2024 18:16:38 +0000
Message-ID: <317488.rc1667402645@nixpkgs.nixlore.dev>
In-Reply-To: <317488.patch.f210aaf4ca00@nixpkgs.nixlore.dev>
References: <317488@nixpkgs.nixlore.dev> <317488.patch.f210aaf4ca00@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317488#discussion_r1667402645
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/snmp.nix b/nixos/modules/services/monitoring/prometheus/exporters/snmp.nix
> @@ -81,6 +81,32 @@ in
> [...]
>      };
> +
> +    environmentFile = mkOption {
> +      type = types.nullOr types.path;
> +      default = null;
> +      example = "/root/prometheus-snmp-exporter.env";
> +      description = ''
> +        Environment file as defined in {manpage}`systemd.exec(5)`.

```suggestion
        EnvironmentFile as defined in {manpage}`systemd.exec(5)`.
```
