From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/corteza: init, nixosTests.corteza: init
Date: Tue, 01 Jul 2025 10:45:58 +0000
Message-ID: <420428.rc2177215625@nixpkgs.nixlore.dev>
In-Reply-To: <420428.rc2174526753@nixpkgs.nixlore.dev>
References: <420428@nixpkgs.nixlore.dev> <420428.rc2174526753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420428#discussion_r2177215625
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/development/corteza.nix b/nixos/modules/services/development/corteza.nix
> @@ -0,0 +1,115 @@
> [...]
> +      default = { };
> +      description = ''
> +        Configuration for Corteza, will be passed as environment variables.
> +        See <https://docs.cortezaproject.org/corteza-docs/2024.9/devops-guide/references/configuration/server.html>.
> +      '';
> +    };
> +
> +    database.createLocally = lib.mkEnableOption "configuring a local PostgreSQL database";

Yes, we've decided that the pattern would better stay in NGIpkgs before we try to upstream it to Nixpkgs.
