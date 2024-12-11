From: "NetaliDev" <NetaliDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/librenms: use db socket when set and add package option
Date: Wed, 11 Dec 2024 11:06:11 +0000
Message-ID: <359182.rc1879867733@nixpkgs.nixlore.dev>
In-Reply-To: <359182.rc1870505281@nixpkgs.nixlore.dev>
References: <359182@nixpkgs.nixlore.dev> <359182.rc1870505281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359182#discussion_r1879867733
X-GitHub-Login: NetaliDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/librenms.nix b/nixos/modules/services/monitoring/librenms.nix
> @@ -59,6 +54,16 @@ in
> [...]
> +      type = types.package;
> +      default = pkgs.librenms.override {
> +        logDir = cfg.logDir;
> +        dataDir = cfg.dataDir;
> +      };
> +      defaultText = "pkgs.librenms.override { logDir = cfg.logDir; dataDir = cfg.dataDir; }";
> +      description = "LibreNMS package to use.";
> +    };

Thank you for the contribution :)
