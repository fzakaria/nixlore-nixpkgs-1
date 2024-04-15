From: "savyajha" <savyajha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefly-iii: init at 6.1.13, nixos/firefly-iii: init
Date: Mon, 15 Apr 2024 16:02:08 +0000
Message-ID: <302136.rc1566028947@nixpkgs.nixlore.dev>
In-Reply-To: <302136.rc1564726607@nixpkgs.nixlore.dev>
References: <302136@nixpkgs.nixlore.dev> <302136.rc1564726607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302136#discussion_r1566028947
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/firefly-iii.nix b/nixos/modules/services/web-apps/firefly-iii.nix
> @@ -0,0 +1,356 @@
> [...]
> +      "d ${cfg.dataDir}/storage/framework          0700 ${user} ${group} - -"
> +      "d ${cfg.dataDir}/storage/framework/cache    0700 ${user} ${group} - -"
> +      "d ${cfg.dataDir}/storage/framework/sessions 0700 ${user} ${group} - -"
> +      "d ${cfg.dataDir}/storage/framework/views    0700 ${user} ${group} - -"
> +      "d ${cfg.dataDir}/storage/logs               0700 ${user} ${group} - -"
> +      "d ${cfg.dataDir}/storage/upload             0700 ${user} ${group} - -"
> +      "d ${cfg.dataDir}/cache                      0700 ${user} ${group} - -"
> +    ];

Made the change.
