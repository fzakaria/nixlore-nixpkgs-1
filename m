From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/radarr,lidarr,readarr,whisparr,prowlarr: add settings option
Date: Sun, 23 Feb 2025 08:50:28 +0000
Message-ID: <384052.rc1966713489@nixpkgs.nixlore.dev>
In-Reply-To: <384052.rc1966615440@nixpkgs.nixlore.dev>
References: <384052@nixpkgs.nixlore.dev> <384052.rc1966615440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384052#discussion_r1966713489
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/servarr/settings-options.nix b/nixos/modules/services/misc/servarr/settings-options.nix
> @@ -0,0 +1,76 @@
> [...]
> +      '';
> +      default = { };
> +      description = ''
> +        Attribute set of arbitrary config options.
> +        Please consult the documentation at the [wiki](https://wiki.servarr.com/useful-tools#using-environment-variables-for-config).
> +
> +        WARNING: this configuration is stored in the world-readable Nix store!
> +        Use [](#opt-services.${name}.environmentFiles) if it contains a secret.

done
