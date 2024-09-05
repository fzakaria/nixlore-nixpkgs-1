From: "Silver-Golden" <Silver-Golden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-folder-size-exporter: init at 0.5.1
Date: Thu, 05 Sep 2024 17:14:32 +0000
Message-ID: <318540.rc1745903578@nixpkgs.nixlore.dev>
In-Reply-To: <318540.rc1742409010@nixpkgs.nixlore.dev>
References: <318540@nixpkgs.nixlore.dev> <318540.rc1742409010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318540#discussion_r1745903578
X-GitHub-Login: Silver-Golden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/folder-size.nix b/nixos/modules/services/monitoring/prometheus/exporters/folder-size.nix
> @@ -0,0 +1,84 @@
> [...]
> +
> +    verbose = lib.mkOption {
> +      type = lib.types.bool;
> +      default = false;
> +      description = ''Enable verbose logging of service.'';
> +    };
> +
> +    directory = {

Maybe not the ``folder`` but definitely the ``root``, since someone may want to have it store the info on a mounted drive.

Can remove the folder if ye want, dosent really matter too much
