From: "fsnkty" <fsnkty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] scrutiny-collector: init at 0.7.2
Date: Wed, 14 Feb 2024 04:07:28 +0000
Message-ID: <287582.rc1488859209@nixpkgs.nixlore.dev>
In-Reply-To: <287582.patch.14f82f081fba@nixpkgs.nixlore.dev>
References: <287582@nixpkgs.nixlore.dev> <287582.patch.14f82f081fba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287582#discussion_r1488859209
X-GitHub-Login: fsnkty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/scrutiny-collector.nix b/nixos/modules/services/monitoring/scrutiny-collector.nix
> @@ -0,0 +1,141 @@
> [...]
> +    };
> +
> +    group = mkOption {
> +      type = types.str;
> +      default = "scrutiny-collector";
> +      description = mdDoc ''
> +        Group under which the scrutiny collector service runs.
> +      '';

```suggestion
      description = " Group under which the scrutiny collector service runs.";
```
same should go for other single line descriptions imo.
