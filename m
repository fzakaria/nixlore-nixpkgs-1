From: "SohamG" <SohamG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Run0
Date: Wed, 09 Jul 2025 16:16:55 +0000
Message-ID: <423642.rc2195438806@nixpkgs.nixlore.dev>
In-Reply-To: <423642.rc2193884747@nixpkgs.nixlore.dev>
References: <423642@nixpkgs.nixlore.dev> <423642.rc2193884747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423642#discussion_r2195438806
X-GitHub-Login: SohamG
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

Okay, I'll mention this in the documentation string instead.
