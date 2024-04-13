From: "savyajha" <savyajha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefly-iii: init at 6.1.13, nixos/firefly-iii: init
Date: Sat, 13 Apr 2024 16:23:20 +0000
Message-ID: <302136.rc1564121750@nixpkgs.nixlore.dev>
In-Reply-To: <302136.rc1564060745@nixpkgs.nixlore.dev>
References: <302136@nixpkgs.nixlore.dev> <302136.rc1564060745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302136#discussion_r1564121750
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/firefly-iii.nix b/nixos/modules/services/web-apps/firefly-iii.nix
> @@ -0,0 +1,387 @@
> [...]
> +        else if false ==     v then "False"
> +        else throw "unsupported type ${typeOf v}: ${(lib.generators.toPretty {}) v}";
> +    };
> +  };
> +
> +  firefly-iii-env = settingsFormat.generate "firefly-iii-env" cfg.settings;
> +
> +  touch-sqlite = if cfg.settings.DB_CONNECTION == "sqlite" then "touch ${cfg.dataDir}/storage/database/database.sqlite" else "";

Done!
