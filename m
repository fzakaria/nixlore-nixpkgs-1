From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Tabby: bump 0.7.0 -> 0.8.3 and add systemd service
Date: Sat, 02 Mar 2024 21:48:21 +0000
Message-ID: <292873.rc1510081832@nixpkgs.nixlore.dev>
In-Reply-To: <292873.patch.d9188fc882a4@nixpkgs.nixlore.dev>
References: <292873@nixpkgs.nixlore.dev> <292873.patch.d9188fc882a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292873#discussion_r1510081832
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/tabby.nix b/nixos/modules/services/misc/tabby.nix
> @@ -0,0 +1,183 @@
> [...]
> +      settings = lib.mkOption {
> +        inherit (format) type;
> +        default = { };
> +        description = lib.mdDoc ''
> +          Tabby scheduler configuration
> +
> +          See for more details:
> +          > https://tabby.tabbyml.com/docs/configuration#usage-collection

The link is wrong here right ?
