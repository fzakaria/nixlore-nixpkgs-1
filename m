From: "Mistyttm" <Mistyttm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mautrix-discord: init mautrix-discord module
Date: Fri, 09 May 2025 14:01:29 +0000
Message-ID: <404871.rc2081759171@nixpkgs.nixlore.dev>
In-Reply-To: <404871.rc2081743966@nixpkgs.nixlore.dev>
References: <404871@nixpkgs.nixlore.dev> <404871.rc2081743966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404871#discussion_r2081759171
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/mautrix-discord.nix b/nixos/modules/services/matrix/mautrix-discord.nix
> @@ -0,0 +1,324 @@
> [...]
> +        defaultText = lib.literalExpression "config.services.matrix-synapse.enable";
> +        description = ''
> +          Whether to add the bridge's app service registration file to
> +          `services.matrix-synapse.settings.app_service_config_files`.
> +        '';
> +      };
> +
> +      dataDir = lib.mkOption {

Ah right, I forgot to actually utilise that
