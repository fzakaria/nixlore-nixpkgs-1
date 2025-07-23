From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pangolin: init
Date: Wed, 23 Jul 2025 13:02:17 +0000
Message-ID: <416148.rc2225536587@nixpkgs.nixlore.dev>
In-Reply-To: <416148.rc2223934660@nixpkgs.nixlore.dev>
References: <416148@nixpkgs.nixlore.dev> <416148.rc2223934660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416148#discussion_r2225536587
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pangolin.nix b/nixos/modules/services/networking/pangolin.nix
> @@ -0,0 +1,593 @@
> [...]
> +            NODE_OPTIONS = "enable-source-maps";
> +            NODE_ENV = "development";
> +            ENVIRONMENT = "prod";
> +          };
> +
> +          preStart = ''
> +            mkdir -p ${cfg.dataDir}/config
> +            touch ${cfg.dataDir}/config/config.yml

Is there a cleaner alternative?
