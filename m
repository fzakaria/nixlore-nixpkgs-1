From: "eliandoran" <eliandoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/mympd: init
Date: Thu, 21 Dec 2023 14:04:27 +0000
Message-ID: <275281.rc1434118200@nixpkgs.nixlore.dev>
In-Reply-To: <275281.rc1433221841@nixpkgs.nixlore.dev>
References: <275281@nixpkgs.nixlore.dev> <275281.rc1433221841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275281#discussion_r1434118200
X-GitHub-Login: eliandoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/mympd.nix b/nixos/modules/services/audio/mympd.nix
> @@ -0,0 +1,127 @@
> [...]
> +        description = lib.mdDoc ''
> +          Whether to enable listening on the SSL port.
> +
> +          Refer to <https://jcorporation.github.io/myMPD/configuration/configuration-files#ssl-options>
> +          for more information.
> +        '';
> +        default = false;
> +      };

@pbsds , done. Had to use `settings.http_port` to match the upstream configuration format.
