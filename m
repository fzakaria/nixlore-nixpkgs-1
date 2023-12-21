From: "eliandoran" <eliandoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/mympd: init
Date: Thu, 21 Dec 2023 14:04:00 +0000
Message-ID: <275281.rc1434117435@nixpkgs.nixlore.dev>
In-Reply-To: <275281.rc1433217660@nixpkgs.nixlore.dev>
References: <275281@nixpkgs.nixlore.dev> <275281.rc1433217660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275281#discussion_r1434117435
X-GitHub-Login: eliandoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/mympd.nix b/nixos/modules/services/audio/mympd.nix
> @@ -0,0 +1,127 @@
> [...]
> +        default = [ ];
> +        example = [ "music" ];
> +        description = lib.mdDoc ''
> +          Additional groups for the systemd service.
> +        '';
> +      };
> +
> +      config = lib.mkOption {

@pbsds , good suggestion to make it RFC42-compliant. Should be OK now.
