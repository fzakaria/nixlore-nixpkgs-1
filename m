From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/sonarr: add settings option
Date: Thu, 13 Feb 2025 19:17:51 +0000
Message-ID: <373576.rc1955086541@nixpkgs.nixlore.dev>
In-Reply-To: <373576.rc1951769145@nixpkgs.nixlore.dev>
References: <373576@nixpkgs.nixlore.dev> <373576.rc1951769145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373576#discussion_r1955086541
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/sonarr.nix b/nixos/modules/services/misc/sonarr.nix
> @@ -27,6 +39,64 @@ in
> [...]
> +          }
> +        '';
> +        default = { };
> +        description = ''
> +          Attribute set of arbitrary config options.
> +          Please consult the documentation at the [wiki](https://wiki.servarr.com/useful-tools#using-environment-variables-for-config).
> +
> +          WARNING: this secret is stored in the world-readable Nix store!

done
