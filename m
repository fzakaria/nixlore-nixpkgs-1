From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefly-iii: init at 6.1.13, nixos/firefly-iii: init
Date: Thu, 11 Apr 2024 14:04:00 +0000
Message-ID: <302136.rc1561078663@nixpkgs.nixlore.dev>
In-Reply-To: <302136.rc1557916668@nixpkgs.nixlore.dev>
References: <302136@nixpkgs.nixlore.dev> <302136.rc1557916668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302136#discussion_r1561078663
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/firefly-iii.nix b/nixos/modules/services/web-apps/firefly-iii.nix
> @@ -0,0 +1,356 @@
> [...]
> +    settings = cfg.settings;
> +  };
> +
> +  firefly-php = "${cfg.package.phpPackage}/bin/php";
> +  artisan = "${cfg.package}/artisan";
> +
> +  fileenv-func = ''
> +    file_env() {

Ah, if it is just copied from wordpress, then that's fine for me.
