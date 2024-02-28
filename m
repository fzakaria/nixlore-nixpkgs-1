From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] TLS Support for Bacula
Date: Wed, 28 Feb 2024 23:00:52 +0000
Message-ID: <292025.rc1506777338@nixpkgs.nixlore.dev>
In-Reply-To: <292025.patch.2af073f71605@nixpkgs.nixlore.dev>
References: <292025@nixpkgs.nixlore.dev> <292025.patch.2af073f71605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292025#discussion_r1506777338
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/bacula.nix b/nixos/modules/services/backup/bacula.nix
> @@ -108,13 +138,99 @@ let
> [...]
> +          component will refuse any connection request that does not use TLS.
> +        '';
> +      };
> +      certificate = mkOption {
> +        type = types.nullOr types.path;
> +        default = null;
> +        description = mdDoc ''
> +          The full path and filename of a PEM encoded TLS certificate.

```suggestion
          The full path to the PEM encoded TLS certificate.
```
