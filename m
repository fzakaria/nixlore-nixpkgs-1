From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] nixos/glitchtip: init module
Date: Sat, 01 Mar 2025 13:45:39 +0000
Message-ID: <386013.rc1976419373@nixpkgs.nixlore.dev>
In-Reply-To: <386013.patch.5da710d274e7@nixpkgs.nixlore.dev>
References: <386013@nixpkgs.nixlore.dev> <386013.patch.5da710d274e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386013#discussion_r1976419373
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/glitchtip.nix b/nixos/modules/services/web-apps/glitchtip.nix
> @@ -0,0 +1,283 @@
> [...]
> +      };
> +
> +      environmentFiles = lib.mkOption {
> +        type = lib.types.listOf lib.types.path;
> +        default = [ ];
> +        example = [ "/run/secrets/glitchtip.env" ];
> +        description = ''
> +          Files to load environment variables from (in addition to [](#opt-services.glitchtip.settings)). This is useful to avoid putting secrets into the nix store. See <https://glitchtip.com/documentation/install#configuration> for more information.

I don't think we need the () here
