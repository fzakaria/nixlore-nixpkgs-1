From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Run0
Date: Wed, 09 Jul 2025 02:36:00 +0000
Message-ID: <423642.rc2193884747@nixpkgs.nixlore.dev>
In-Reply-To: <423642.patch.a8fc3bbe4d47@nixpkgs.nixlore.dev>
References: <423642@nixpkgs.nixlore.dev> <423642.patch.a8fc3bbe4d47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423642#discussion_r2193884747
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/run0.nix b/nixos/modules/security/run0.nix
> @@ -0,0 +1,71 @@
> [...]
> +
> +    pamCfg = lib.mkOption {
> +      type = options.security.pam.services.type;
> +      default = {};
> +      description = ''
> +        Extra settings to add to systemd-run0 pam service.
> +      '';
> +    };

This option is unnecessary. There is nothing stopping users from configuring `security.pam.services.run0` manually.
