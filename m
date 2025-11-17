From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ersatztv: init at 25.8.0; nixos/ersatztv init module
Date: Mon, 17 Nov 2025 15:14:50 +0000
Message-ID: <348655.rc2534483967@nixpkgs.nixlore.dev>
In-Reply-To: <348655.rc2533502811@nixpkgs.nixlore.dev>
References: <348655@nixpkgs.nixlore.dev> <348655.rc2533502811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348655#discussion_r2534483967
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/ersatztv.nix b/nixos/modules/services/misc/ersatztv.nix
> @@ -0,0 +1,114 @@
> [...]
> +        };
> +
> +        environment = {
> +          ETV_CONFIG_FOLDER = "${cfg.stateDir}/config";
> +          ETV_TRANSCODE_FOLDER = "${cfg.stateDir}/transcode";
> +          ETV_BASE_URL = cfg.baseUrl;
> +        };
> +      };

Fine with me.
